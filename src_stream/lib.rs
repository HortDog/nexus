//! A non-blocking stream of a nexus simulation's states (NEXUS_FORK.md, Phase 7).
//!
//! The simulation's thread calls [`StateStream::after_step`] after each step: snapshots whose copies
//! have finished are put in a one-slot mailbox (the newest wins), and when a snapshot is due a copy
//! of the chosen environments' poses is queued into one of three readback slots, and the step goes
//! on. It never calls `synchronize` or a blocking read. A viewer's thread takes the newest snapshot
//! from the [`StreamReceiver`] when it draws. A snapshot due while every slot is busy, or one
//! replaced in the mailbox before it was taken, is counted dropped.

use std::sync::atomic::{AtomicU64, Ordering};
use std::sync::{Arc, Mutex};

use khal::backend::{GpuBackend, GpuBackendError, GpuReadback};
use nexus3d::prelude::NexusState;
use nexus3d::rbd::math::Pose;

/// The chosen environments' bodies at a step.
#[derive(Clone, Debug, PartialEq)]
pub struct Snapshot {
    /// The step it was taken after (counted by the caller).
    pub step: u64,
    /// The environments in it, in order.
    pub envs: Vec<u32>,
    /// Bodies an environment (the template's slots).
    pub bodies: u32,
    /// Each environment's bodies' poses, environment-major: `poses[e * bodies + local]`.
    pub poses: Vec<Pose>,
}

/// Counts both sides read.
#[derive(Default, Debug)]
pub struct StreamStats {
    /// Snapshots queued, delivered to the mailbox, and dropped (no free slot, or replaced unread).
    pub queued: AtomicU64,
    pub delivered: AtomicU64,
    pub dropped: AtomicU64,
    pub taken: AtomicU64,
}

#[derive(Default)]
struct Mailbox {
    newest: Option<Snapshot>,
}

/// The viewer's end.
#[derive(Clone)]
pub struct StreamReceiver {
    mailbox: Arc<Mutex<Mailbox>>,
    pub stats: Arc<StreamStats>,
}

impl StreamReceiver {
    /// The newest snapshot not taken yet, if any.
    pub fn take(&self) -> Option<Snapshot> {
        let taken = self.mailbox.lock().ok()?.newest.take();
        if taken.is_some() {
            self.stats.taken.fetch_add(1, Ordering::Relaxed);
        }
        taken
    }
}

struct Slot {
    readback: GpuReadback<Pose>,
    /// The step and environments of the copy in flight, if one is.
    pending: Option<(u64, Vec<u32>)>,
}

/// The simulation's end.
pub struct StateStream {
    slots: Vec<Slot>,
    /// A snapshot every this many steps (1: every step).
    pub every: u64,
    envs: Vec<u32>,
    bodies: u32,
    batches: u32,
    mailbox: Arc<Mutex<Mailbox>>,
    stats: Arc<StreamStats>,
    scratch: Vec<Pose>,
    /// Off: nothing is queued (a bench's "stream off" window), what is in flight still lands.
    pub on: bool,
}

impl StateStream {
    /// A stream of `envs`' poses (a finalized state's), a snapshot every `every` steps.
    pub fn new(backend: &GpuBackend, state: &NexusState, envs: Vec<u32>, every: u64) -> Result<(StateStream, StreamReceiver), GpuBackendError> {
        let rbd = state.rbd.as_ref().expect("a finalized state");
        let batches = rbd.num_batches();
        let bodies = rbd.body_poses().len() as u32 / batches.max(1);
        let len = (envs.len() as u32 * bodies).max(1) as usize;
        let slots = (0..3)
            .map(|_| Ok(Slot { readback: GpuReadback::new(backend, len)?, pending: None }))
            .collect::<Result<Vec<_>, GpuBackendError>>()?;
        let mailbox = Arc::new(Mutex::new(Mailbox::default()));
        let stats = Arc::new(StreamStats::default());
        Ok((
            StateStream { slots, every: every.max(1), envs, bodies, batches, mailbox: mailbox.clone(), stats: stats.clone(), scratch: vec![Pose::default(); len], on: true },
            StreamReceiver { mailbox, stats },
        ))
    }

    /// After a step (`step` counted by the caller): finished copies to the mailbox; a new copy queued
    /// if one is due and a slot is free. Never waits.
    pub fn after_step(&mut self, backend: &GpuBackend, state: &NexusState, step: u64) -> Result<(), GpuBackendError> {
        // The copies in flight are looked at once a snapshot's interval, not every step: each look
        // polls the device, and fewer polls cost nothing. (Looking every step was first blamed for the
        // stream's cost on WebGPU; measured, it changed nothing: Sighthound's F1.md, 1.6.) A snapshot
        // lands up to an interval late.
        let look = step.is_multiple_of(self.every) || !self.on;
        for slot in self.slots.iter_mut().filter(|_| look) {
            if slot.pending.is_some() && slot.readback.try_take(backend, &mut self.scratch) {
                let (at, envs) = slot.pending.take().expect("pending");
                let poses = if envs.len() as u32 == self.batches && envs.iter().enumerate().all(|(i, e)| *e == i as u32) {
                    // The whole buffer, interleaved: put it environment-major.
                    let (b, n) = (self.bodies as usize, self.batches as usize);
                    (0..n).flat_map(|e| (0..b).map(move |l| (e, l))).map(|(e, l)| self.scratch[l * n + e]).collect()
                } else {
                    self.scratch.clone()
                };
                let snapshot = Snapshot { step: at, envs, bodies: self.bodies, poses };
                let mut mailbox = self.mailbox.lock().expect("the mailbox");
                // The newest wins; one older not taken is dropped (unless this is older still).
                match &mailbox.newest {
                    Some(old) if old.step > snapshot.step => {
                        self.stats.dropped.fetch_add(1, Ordering::Relaxed);
                    }
                    Some(_) => {
                        self.stats.dropped.fetch_add(1, Ordering::Relaxed);
                        mailbox.newest = Some(snapshot);
                    }
                    None => mailbox.newest = Some(snapshot),
                }
                self.stats.delivered.fetch_add(1, Ordering::Relaxed);
            }
        }
        if !self.on || step % self.every != 0 {
            return Ok(());
        }
        let Some(index) = self.slots.iter().position(|s| s.pending.is_none()) else {
            self.stats.dropped.fetch_add(1, Ordering::Relaxed);
            return Ok(());
        };
        let rbd = state.rbd.as_ref().expect("a finalized state");
        let buffer = rbd.body_poses().buffer();
        let (bodies, batches) = (self.bodies, self.batches);
        let all = self.all();
        let slot = &mut self.slots[index];
        if all {
            // Every environment: the whole buffer in one copy, put environment-major when it lands.
            slot.readback.request_copy(backend, buffer, 0)?;
        } else {
            // The poses are interleaved (`local * batches + env`): each (environment, body) one
            // pose, gathered environment-major.
            let ranges: Vec<(&khal::backend::GpuBuffer<Pose>, usize, usize)> = self
                .envs
                .iter()
                .flat_map(|&e| (0..bodies).map(move |l| (buffer, (l * batches + e) as usize, 1)))
                .collect();
            slot.readback.request(backend, &ranges)?;
        }
        slot.pending = Some((step, self.envs.clone()));
        self.stats.queued.fetch_add(1, Ordering::Relaxed);
        Ok(())
    }

    /// Every environment, in order: one copy of the whole buffer.
    fn all(&self) -> bool {
        self.envs.len() as u32 == self.batches && self.envs.iter().enumerate().all(|(i, e)| *e == i as u32)
    }

    /// Which environments are streamed: changing it changes the next copies' ranges only.
    pub fn set_envs(&mut self, backend: &GpuBackend, envs: Vec<u32>) -> Result<(), GpuBackendError> {
        let len = (envs.len() as u32 * self.bodies).max(1) as usize;
        if len != self.scratch.len() {
            for slot in &mut self.slots {
                slot.readback = GpuReadback::new(backend, len)?;
                slot.pending = None;
            }
            self.scratch = vec![Pose::default(); len];
        }
        self.envs = envs;
        Ok(())
    }
}
