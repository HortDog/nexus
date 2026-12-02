; ModuleID = '/var/home/horto/Projects/nexus/target-cuda/khal-cuda-oxide/ptx/nexus_aero_shaders3d.linked.ll'
source_filename = "llvm-link"
target datalayout = "e-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@.str = private unnamed_addr constant [11 x i8] c"__CUDA_FTZ\00", align 1
@.str.2 = private unnamed_addr constant [17 x i8] c"__CUDA_PREC_SQRT\00", align 1
@llvm.used = appending global [1 x ptr] [ptr @gpu_aero_probe_cuda_entry_8023f443f9ff91d4], section "llvm.metadata"

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_aero_probe_cuda_entry_8023f443f9ff91d4(ptr readonly captures(none) %v0, i64 %v1, ptr readonly captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr writeonly captures(none) %v6, i64 %v7, ptr readonly captures(none) %v8, i64 %v9) #0 {
entry:
  %result.i.i.i.i1.i.i.i = alloca [7 x i32], align 4
  %result.i.i.i.i.i.i.i = alloca [7 x i32], align 4
  %v30 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v129 = icmp ult i64 %v9, 3
  br i1 %v129, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v41 = getelementptr inbounds nuw i8, ptr %v8, i64 8
  %v37 = getelementptr inbounds nuw i8, ptr %v8, i64 4
  %v34 = load i32, ptr %v8, align 4
  %v38 = load i32, ptr %v37, align 4
  %v42 = load i32, ptr %v41, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v79 = phi i32 [ %v42, %bb2 ], [ %v127, %entry ]
  %v78 = phi i32 [ %v38, %bb2 ], [ %v126, %entry ]
  %v77 = phi i32 [ %v34, %bb2 ], [ %v125, %entry ]
  %v80 = mul i32 %v77, %v78
  %v81 = mul i32 %v80, %v79
  %v82 = mul i32 %v125, %v126
  %v83 = mul i32 %v82, %v127
  %v84 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v131 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v132 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v136 = mul nuw i32 %v126, %v132
  %reass.add = add nuw i32 %v136, %v131
  %reass.mul = mul i32 %reass.add, %v125
  %v137 = add i32 %reass.mul, %v84
  %v7.fr = freeze i64 %v7
  %invariant.umin = tail call i64 @llvm.umin.i64(i64 %v1, i64 %v7.fr)
  %v86.not4 = icmp ult i32 %v137, %v81
  br i1 %v86.not4, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v88.not = icmp eq i32 %v77, 0
  %v98.not = icmp eq i32 %v80, 0
  %v38.i = icmp eq i64 %v3, 0
  %v42.i = icmp eq i64 %v5, 0
  %0 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 4
  %1 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 8
  %2 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 12
  %3 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 16
  %4 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 20
  %5 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i.i.i.i, i64 24
  %6 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 4
  %7 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 8
  %8 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 12
  %9 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 20
  %11 = getelementptr inbounds nuw i8, ptr %result.i.i.i.i1.i.i.i, i64 24
  br i1 %v88.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v94.not = icmp eq i32 %v78, 0
  br i1 %v94.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v98.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v855 = phi i32 [ %v110, %bb19 ], [ %v137, %bb13.lr.ph.split.split ]
  %v855.frozen = freeze i32 %v855
  %v77.frozen = freeze i32 %v77
  %v93 = udiv i32 %v855.frozen, %v77.frozen
  %12 = mul i32 %v93, %v77.frozen
  %v90.decomposed = sub i32 %v855.frozen, %12
  %v100 = udiv i32 %v855, %v80
  %v27.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90.decomposed, i32 %v119) #9
  %v28.i = extractvalue { i32, i1 } %v27.i, 1
  br i1 %v28.i, label %bb29.i, label %bb15.i

bb15.i:                                           ; preds = %bb13
  %v96 = urem i32 %v93, %v78
  %v83.i = extractvalue { i32, i1 } %v27.i, 0
  %v84.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v96, i32 %v120) #9
  %v85.i = extractvalue { i32, i1 } %v84.i, 1
  br i1 %v85.i, label %bb33.i, label %bb16.i

bb16.i:                                           ; preds = %bb15.i
  %v87.i = extractvalue { i32, i1 } %v84.i, 0
  %v88.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v100, i32 %v121) #9
  %v89.i = extractvalue { i32, i1 } %v88.i, 1
  br i1 %v89.i, label %bb34.i, label %bb17.i

bb17.i:                                           ; preds = %bb16.i
  %v91.i = extractvalue { i32, i1 } %v88.i, 0
  %v100.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v83.i, i32 %v30) #9
  %v101.i = extractvalue { i32, i1 } %v100.i, 1
  br i1 %v101.i, label %bb35.i, label %bb18.i

bb18.i:                                           ; preds = %bb17.i
  %v103.i = extractvalue { i32, i1 } %v100.i, 0
  %v104.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v87.i, i32 %v114) #9
  %v105.i = extractvalue { i32, i1 } %v104.i, 1
  br i1 %v105.i, label %bb36.i, label %bb19.i

bb19.i:                                           ; preds = %bb18.i
  %v108.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v91.i, i32 %v115) #9
  %v109.i = extractvalue { i32, i1 } %v108.i, 1
  br i1 %v109.i, label %bb37.i, label %bb20.i

bb20.i:                                           ; preds = %bb19.i
  %v112.i = zext i32 %v103.i to i64
  %or.cond.not3 = icmp ule i64 %invariant.umin, %v112.i
  %or.cond1 = select i1 %or.cond.not3, i1 true, i1 %v38.i
  %or.cond2 = select i1 %or.cond1, i1 true, i1 %v42.i
  br i1 %or.cond2, label %_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_.exit, label %bb21.i

bb21.i:                                           ; preds = %bb20.i
  %v119.i = getelementptr inbounds nuw { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v0, i64 %v112.i
  %v121.unpack.i = load float, ptr %v119.i, align 4
  %v121.elt13.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 4
  %v121.unpack14.i = load float, ptr %v121.elt13.i, align 4
  %v121.elt15.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 8
  %v121.unpack16.i = load float, ptr %v121.elt15.i, align 4
  %v121.elt17.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 12
  %v121.unpack18.i = load float, ptr %v121.elt17.i, align 4
  %v122.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 16
  %v123.unpack.i = load float, ptr %v122.i, align 4
  %v123.elt20.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 20
  %v123.unpack21.i = load float, ptr %v123.elt20.i, align 4
  %v123.elt22.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 24
  %v123.unpack23.i = load float, ptr %v123.elt22.i, align 4
  %v124.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 28
  %v125.i = load float, ptr %v124.i, align 4
  %v126.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 32
  %v127.unpack.i = load float, ptr %v126.i, align 4
  %v127.elt25.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 36
  %v127.unpack26.i = load float, ptr %v127.elt25.i, align 4
  %v127.elt27.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 40
  %v127.unpack28.i = load float, ptr %v127.elt27.i, align 4
  %v128.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 44
  %v129.i = load float, ptr %v128.i, align 4
  %v130.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 48
  %v131.unpack.i = load float, ptr %v130.i, align 4
  %v131.elt30.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 52
  %v131.unpack31.i = load float, ptr %v131.elt30.i, align 4
  %v131.elt32.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 56
  %v131.unpack33.i = load float, ptr %v131.elt32.i, align 4
  %v132.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 60
  %v133.i = load float, ptr %v132.i, align 4
  %v134.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 64
  %v135.unpack.i = load float, ptr %v134.i, align 4
  %v135.elt35.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 68
  %v135.unpack36.i = load float, ptr %v135.elt35.i, align 4
  %v135.elt37.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 72
  %v135.unpack38.i = load float, ptr %v135.elt37.i, align 4
  %v136.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 76
  %v137.i = load float, ptr %v136.i, align 4
  %v138.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 80
  %v139.unpack.i = load float, ptr %v138.i, align 4
  %v139.elt40.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 84
  %v139.unpack41.i = load float, ptr %v139.elt40.i, align 4
  %v139.elt42.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 88
  %v139.unpack43.i = load float, ptr %v139.elt42.i, align 4
  %v140.i = getelementptr inbounds nuw i8, ptr %v119.i, i64 92
  %v141.i = load float, ptr %v140.i, align 4
  %v47.i = urem i64 %v112.i, %v3
  %v150.i = getelementptr inbounds nuw { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v2, i64 %v47.i
  %v151.unpack.unpack.i = load float, ptr %v150.i, align 4
  %v151.unpack.elt72.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 4
  %v151.unpack.unpack73.i = load float, ptr %v151.unpack.elt72.i, align 4
  %v151.unpack.elt74.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 8
  %v151.unpack.unpack75.i = load float, ptr %v151.unpack.elt74.i, align 4
  %v151.unpack.elt76.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 12
  %v151.unpack.unpack77.i = load float, ptr %v151.unpack.elt76.i, align 4
  %v151.elt45.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 16
  %v151.unpack46.unpack.i = load float, ptr %v151.elt45.i, align 4
  %v151.unpack46.elt79.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 20
  %v151.unpack46.unpack80.i = load float, ptr %v151.unpack46.elt79.i, align 4
  %v151.unpack46.elt81.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 24
  %v151.unpack46.unpack82.i = load float, ptr %v151.unpack46.elt81.i, align 4
  %v151.elt47.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 28
  %v151.unpack48.i = load float, ptr %v151.elt47.i, align 4
  %v151.elt49.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 32
  %v151.unpack50.i = load float, ptr %v151.elt49.i, align 4
  %v151.elt51.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 36
  %v151.unpack52.i = load float, ptr %v151.elt51.i, align 4
  %v151.elt53.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 40
  %v151.unpack54.i = load float, ptr %v151.elt53.i, align 4
  %v151.elt55.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 44
  %v151.unpack56.i = load float, ptr %v151.elt55.i, align 4
  %v151.elt57.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 48
  %v151.unpack58.i = load float, ptr %v151.elt57.i, align 4
  %v151.elt59.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 52
  %v151.unpack60.i = load float, ptr %v151.elt59.i, align 4
  %v151.elt61.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 56
  %v151.unpack62.i = load float, ptr %v151.elt61.i, align 4
  %v151.elt63.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 60
  %v151.unpack64.i = load float, ptr %v151.elt63.i, align 4
  %v151.elt67.i = getelementptr inbounds nuw i8, ptr %v150.i, i64 68
  %v151.unpack68.i = load float, ptr %v151.elt67.i, align 4
  %v50.i = urem i64 %v112.i, %v5
  %v160.i = getelementptr inbounds nuw { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v4, i64 %v50.i
  %v161.unpack.unpack.i = load float, ptr %v160.i, align 4
  %v161.unpack.elt105.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 4
  %v161.unpack.unpack106.i = load float, ptr %v161.unpack.elt105.i, align 4
  %v161.unpack.elt107.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 8
  %v161.unpack.unpack108.i = load float, ptr %v161.unpack.elt107.i, align 4
  %v161.elt92.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 16
  %v161.unpack93.unpack.i = load float, ptr %v161.elt92.i, align 4
  %v161.unpack93.elt110.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 20
  %v161.unpack93.unpack111.i = load float, ptr %v161.unpack93.elt110.i, align 4
  %v161.unpack93.elt112.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 24
  %v161.unpack93.unpack113.i = load float, ptr %v161.unpack93.elt112.i, align 4
  %v161.elt94.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 28
  %v161.unpack95.i = load float, ptr %v161.elt94.i, align 4
  %v161.elt96.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 32
  %v161.unpack97.i = load float, ptr %v161.elt96.i, align 4
  %v161.elt98.i = getelementptr inbounds nuw i8, ptr %v160.i, i64 36
  %v161.unpack99.i = load float, ptr %v161.elt98.i, align 4
  %v26.i.i.i = fmul contract float %v121.unpack.i, %v121.unpack.i
  %v27.i.i.i = fmul contract float %v121.unpack14.i, %v121.unpack14.i
  %v28.i.i.i = fadd contract float %v26.i.i.i, %v27.i.i.i
  %v29.i.i.i = fmul contract float %v121.unpack16.i, %v121.unpack16.i
  %v30.i.i.i = fadd contract float %v28.i.i.i, %v29.i.i.i
  %v37.i.i.i = fmul contract float %v121.unpack18.i, %v121.unpack18.i
  %v38.i.i.i = fsub contract float %v37.i.i.i, %v30.i.i.i
  %v39.i.i.i = fmul contract float %v38.i.i.i, %v151.unpack46.unpack.i
  %v40.i.i.i = fmul contract float %v38.i.i.i, %v151.unpack46.unpack80.i
  %v41.i.i.i = fmul contract float %v38.i.i.i, %v151.unpack46.unpack82.i
  %v42.i.i.i = fmul contract float %v121.unpack.i, %v151.unpack46.unpack.i
  %v43.i.i.i = fmul contract float %v121.unpack14.i, %v151.unpack46.unpack80.i
  %v44.i.i.i = fadd contract float %v42.i.i.i, %v43.i.i.i
  %v45.i.i.i = fmul contract float %v121.unpack16.i, %v151.unpack46.unpack82.i
  %v46.i.i.i = fadd contract float %v44.i.i.i, %v45.i.i.i
  %v47.i.i.i = fmul contract float %v46.i.i.i, 2.000000e+00
  %v48.i.i.i = fmul contract float %v121.unpack.i, %v47.i.i.i
  %v49.i.i.i = fmul contract float %v121.unpack14.i, %v47.i.i.i
  %v50.i.i.i = fmul contract float %v121.unpack16.i, %v47.i.i.i
  %v51.i.i.i = fadd contract float %v39.i.i.i, %v48.i.i.i
  %v52.i.i.i = fadd contract float %v40.i.i.i, %v49.i.i.i
  %v53.i.i.i = fadd contract float %v41.i.i.i, %v50.i.i.i
  %v54.i.i.i = fmul contract float %v121.unpack14.i, %v151.unpack46.unpack82.i
  %v55.i.i.i = fmul contract float %v121.unpack16.i, %v151.unpack46.unpack80.i
  %v56.i.i.i = fsub contract float %v54.i.i.i, %v55.i.i.i
  %v57.i.i.i = fmul contract float %v121.unpack16.i, %v151.unpack46.unpack.i
  %v58.i.i.i = fmul contract float %v121.unpack.i, %v151.unpack46.unpack82.i
  %v59.i.i.i = fsub contract float %v57.i.i.i, %v58.i.i.i
  %v60.i.i.i = fmul contract float %v121.unpack.i, %v151.unpack46.unpack80.i
  %v61.i.i.i = fmul contract float %v121.unpack14.i, %v151.unpack46.unpack.i
  %v62.i.i.i = fsub contract float %v60.i.i.i, %v61.i.i.i
  %v63.i.i.i = fmul contract float %v121.unpack18.i, 2.000000e+00
  %v64.i.i.i = fmul contract float %v63.i.i.i, %v56.i.i.i
  %v65.i.i.i = fmul contract float %v63.i.i.i, %v59.i.i.i
  %v66.i.i.i = fmul contract float %v63.i.i.i, %v62.i.i.i
  %v67.i.i.i = fadd contract float %v64.i.i.i, %v51.i.i.i
  %v68.i.i.i = fadd contract float %v65.i.i.i, %v52.i.i.i
  %v69.i.i.i = fadd contract float %v66.i.i.i, %v53.i.i.i
  %v152.i.i = fadd contract float %v123.unpack.i, %v67.i.i.i
  %v155.i.i = fadd contract float %v123.unpack21.i, %v68.i.i.i
  %v158.i.i = fadd contract float %v123.unpack23.i, %v69.i.i.i
  %v165.i.i = fsub contract float %v152.i.i, %v127.unpack.i
  %v166.i.i = fsub contract float %v155.i.i, %v127.unpack26.i
  %v167.i.i = fsub contract float %v158.i.i, %v127.unpack28.i
  %v180.i.i = fmul contract float %v135.unpack36.i, %v167.i.i
  %v181.i.i = fmul contract float %v135.unpack38.i, %v166.i.i
  %v182.i.i = fsub contract float %v180.i.i, %v181.i.i
  %v183.i.i = fmul contract float %v135.unpack38.i, %v165.i.i
  %v184.i.i = fmul contract float %v135.unpack.i, %v167.i.i
  %v185.i.i = fsub contract float %v183.i.i, %v184.i.i
  %v186.i.i = fmul contract float %v135.unpack.i, %v166.i.i
  %v187.i.i = fmul contract float %v135.unpack36.i, %v165.i.i
  %v188.i.i = fsub contract float %v186.i.i, %v187.i.i
  %v189.i.i = fadd contract float %v131.unpack.i, %v182.i.i
  %v190.i.i = fadd contract float %v131.unpack31.i, %v185.i.i
  %v191.i.i = fadd contract float %v131.unpack33.i, %v188.i.i
  %v198.i.i = fsub contract float %v189.i.i, %v139.unpack.i
  %v199.i.i = fsub contract float %v190.i.i, %v139.unpack41.i
  %v200.i.i = fsub contract float %v191.i.i, %v139.unpack43.i
  %v36.i.i.i = fmul contract float %v121.unpack18.i, %v151.unpack.unpack.i
  %v37.i15.i.i = fmul contract float %v121.unpack.i, %v151.unpack.unpack77.i
  %v38.i16.i.i = fadd contract float %v36.i.i.i, %v37.i15.i.i
  %v39.i17.i.i = fmul contract float %v121.unpack14.i, %v151.unpack.unpack75.i
  %v40.i18.i.i = fadd contract float %v39.i17.i.i, %v38.i16.i.i
  %v41.i19.i.i = fmul contract float %v121.unpack16.i, %v151.unpack.unpack73.i
  %v42.i20.i.i = fsub contract float %v40.i18.i.i, %v41.i19.i.i
  %v43.i21.i.i = fmul contract float %v121.unpack18.i, %v151.unpack.unpack73.i
  %v44.i22.i.i = fmul contract float %v121.unpack.i, %v151.unpack.unpack75.i
  %v45.i23.i.i = fsub contract float %v43.i21.i.i, %v44.i22.i.i
  %v46.i24.i.i = fmul contract float %v121.unpack14.i, %v151.unpack.unpack77.i
  %v47.i25.i.i = fadd contract float %v45.i23.i.i, %v46.i24.i.i
  %v48.i26.i.i = fmul contract float %v121.unpack16.i, %v151.unpack.unpack.i
  %v49.i27.i.i = fadd contract float %v48.i26.i.i, %v47.i25.i.i
  %v50.i28.i.i = fmul contract float %v121.unpack18.i, %v151.unpack.unpack75.i
  %v51.i29.i.i = fmul contract float %v121.unpack.i, %v151.unpack.unpack73.i
  %v52.i30.i.i = fadd contract float %v51.i29.i.i, %v50.i28.i.i
  %v53.i31.i.i = fmul contract float %v121.unpack14.i, %v151.unpack.unpack.i
  %v54.i32.i.i = fsub contract float %v52.i30.i.i, %v53.i31.i.i
  %v55.i33.i.i = fmul contract float %v121.unpack16.i, %v151.unpack.unpack77.i
  %v56.i34.i.i = fadd contract float %v55.i33.i.i, %v54.i32.i.i
  %v57.i35.i.i = fmul contract float %v121.unpack18.i, %v151.unpack.unpack77.i
  %v58.i36.i.i = fmul contract float %v121.unpack.i, %v151.unpack.unpack.i
  %v59.i37.i.i = fsub contract float %v57.i35.i.i, %v58.i36.i.i
  %v60.i38.i.i = fmul contract float %v121.unpack14.i, %v151.unpack.unpack73.i
  %v61.i39.i.i = fsub contract float %v59.i37.i.i, %v60.i38.i.i
  %v62.i40.i.i = fmul contract float %v121.unpack16.i, %v151.unpack.unpack75.i
  %v63.i41.i.i = fsub contract float %v61.i39.i.i, %v62.i40.i.i
  %v26.i46.i.i = fmul contract float %v42.i20.i.i, %v42.i20.i.i
  %v27.i47.i.i = fmul contract float %v49.i27.i.i, %v49.i27.i.i
  %v28.i48.i.i = fadd contract float %v27.i47.i.i, %v26.i46.i.i
  %v29.i49.i.i = fmul contract float %v56.i34.i.i, %v56.i34.i.i
  %v30.i50.i.i = fadd contract float %v29.i49.i.i, %v28.i48.i.i
  %v37.i51.i.i = fmul contract float %v63.i41.i.i, %v63.i41.i.i
  %v38.i52.i.i = fsub contract float %v37.i51.i.i, %v30.i50.i.i
  %v40.i54.i.i = fmul contract float %v38.i52.i.i, 0.000000e+00
  %v43.i57.i.i = fmul contract float %v49.i27.i.i, 0.000000e+00
  %v44.i58.i.i = fadd contract float %v42.i20.i.i, %v43.i57.i.i
  %v45.i59.i.i = fmul contract float %v56.i34.i.i, 0.000000e+00
  %v46.i60.i.i = fadd contract float %v45.i59.i.i, %v44.i58.i.i
  %v47.i61.i.i = fmul contract float %v46.i60.i.i, 2.000000e+00
  %v48.i62.i.i = fmul contract float %v42.i20.i.i, %v47.i61.i.i
  %v49.i63.i.i = fmul contract float %v49.i27.i.i, %v47.i61.i.i
  %v50.i64.i.i = fmul contract float %v56.i34.i.i, %v47.i61.i.i
  %v51.i65.i.i = fadd contract float %v38.i52.i.i, %v48.i62.i.i
  %v52.i66.i.i = fadd contract float %v49.i63.i.i, %v40.i54.i.i
  %v53.i67.i.i = fadd contract float %v50.i64.i.i, %v40.i54.i.i
  %v56.i70.i.i = fsub contract float %v43.i57.i.i, %v45.i59.i.i
  %v58.i72.i.i = fmul contract float %v42.i20.i.i, 0.000000e+00
  %v59.i73.i.i = fsub contract float %v56.i34.i.i, %v58.i72.i.i
  %v62.i76.i.i = fsub contract float %v58.i72.i.i, %v49.i27.i.i
  %v63.i77.i.i = fmul contract float %v63.i41.i.i, 2.000000e+00
  %v64.i78.i.i = fmul contract float %v63.i77.i.i, %v56.i70.i.i
  %v65.i79.i.i = fmul contract float %v63.i77.i.i, %v59.i73.i.i
  %v66.i80.i.i = fmul contract float %v63.i77.i.i, %v62.i76.i.i
  %v67.i81.i.i = fadd contract float %v64.i78.i.i, %v51.i65.i.i
  %v68.i82.i.i = fadd contract float %v65.i79.i.i, %v52.i66.i.i
  %v69.i83.i.i = fadd contract float %v66.i80.i.i, %v53.i67.i.i
  %v44.i99.i.i = fadd contract float %v49.i27.i.i, %v58.i72.i.i
  %v46.i101.i.i = fadd contract float %v45.i59.i.i, %v44.i99.i.i
  %v47.i102.i.i = fmul contract float %v46.i101.i.i, 2.000000e+00
  %v48.i103.i.i = fmul contract float %v42.i20.i.i, %v47.i102.i.i
  %v49.i104.i.i = fmul contract float %v49.i27.i.i, %v47.i102.i.i
  %v50.i105.i.i = fmul contract float %v56.i34.i.i, %v47.i102.i.i
  %v51.i106.i.i = fadd contract float %v40.i54.i.i, %v48.i103.i.i
  %v52.i107.i.i = fadd contract float %v38.i52.i.i, %v49.i104.i.i
  %v53.i108.i.i = fadd contract float %v40.i54.i.i, %v50.i105.i.i
  %v56.i111.i.i = fsub contract float %v43.i57.i.i, %v56.i34.i.i
  %v59.i114.i.i = fsub contract float %v45.i59.i.i, %v58.i72.i.i
  %v62.i117.i.i = fsub contract float %v42.i20.i.i, %v43.i57.i.i
  %v64.i119.i.i = fmul contract float %v63.i77.i.i, %v56.i111.i.i
  %v65.i120.i.i = fmul contract float %v63.i77.i.i, %v59.i114.i.i
  %v66.i121.i.i = fmul contract float %v63.i77.i.i, %v62.i117.i.i
  %v67.i122.i.i = fadd contract float %v64.i119.i.i, %v51.i106.i.i
  %v68.i123.i.i = fadd contract float %v65.i120.i.i, %v52.i107.i.i
  %v69.i124.i.i = fadd contract float %v66.i121.i.i, %v53.i108.i.i
  %v44.i140.i.i = fadd contract float %v43.i57.i.i, %v58.i72.i.i
  %v46.i142.i.i = fadd contract float %v56.i34.i.i, %v44.i140.i.i
  %v47.i143.i.i = fmul contract float %v46.i142.i.i, 2.000000e+00
  %v48.i144.i.i = fmul contract float %v42.i20.i.i, %v47.i143.i.i
  %v49.i145.i.i = fmul contract float %v49.i27.i.i, %v47.i143.i.i
  %v50.i146.i.i = fmul contract float %v56.i34.i.i, %v47.i143.i.i
  %v51.i147.i.i = fadd contract float %v40.i54.i.i, %v48.i144.i.i
  %v52.i148.i.i = fadd contract float %v40.i54.i.i, %v49.i145.i.i
  %v53.i149.i.i = fadd contract float %v38.i52.i.i, %v50.i146.i.i
  %v56.i152.i.i = fsub contract float %v49.i27.i.i, %v45.i59.i.i
  %v59.i155.i.i = fsub contract float %v45.i59.i.i, %v42.i20.i.i
  %v62.i158.i.i = fsub contract float %v58.i72.i.i, %v43.i57.i.i
  %v64.i160.i.i = fmul contract float %v63.i77.i.i, %v56.i152.i.i
  %v65.i161.i.i = fmul contract float %v63.i77.i.i, %v59.i155.i.i
  %v66.i162.i.i = fmul contract float %v63.i77.i.i, %v62.i158.i.i
  %v67.i163.i.i = fadd contract float %v64.i160.i.i, %v51.i147.i.i
  %v68.i164.i.i = fadd contract float %v65.i161.i.i, %v52.i148.i.i
  %v69.i165.i.i = fadd contract float %v66.i162.i.i, %v53.i149.i.i
  %v251.i.i = fmul contract float %v67.i81.i.i, %v198.i.i
  %v252.i.i = fmul contract float %v68.i82.i.i, %v199.i.i
  %v253.i.i = fadd contract float %v251.i.i, %v252.i.i
  %v254.i.i = fmul contract float %v69.i83.i.i, %v200.i.i
  %v255.i.i = fadd contract float %v254.i.i, %v253.i.i
  %v262.i.i = fmul contract float %v67.i163.i.i, %v198.i.i
  %v263.i.i = fmul contract float %v68.i164.i.i, %v199.i.i
  %v264.i.i = fadd contract float %v262.i.i, %v263.i.i
  %v265.i.i = fmul contract float %v69.i165.i.i, %v200.i.i
  %v266.i.i = fadd contract float %v265.i.i, %v264.i.i
  %v267.i.i = fmul contract float %v255.i.i, %v255.i.i
  %v268.i.i = fmul contract float %v266.i.i, %v266.i.i
  %v269.i.i = fadd contract float %v267.i.i, %v268.i.i
  %v270.i.i = fcmp uge float %v269.i.i, 0x3EB0C6F7C0000000
  br i1 %v270.i.i, label %bb2.i.i, label %nexus_aero_model3d__surface_forces.exit.i

bb2.i.i:                                          ; preds = %bb21.i
  %v107.i.i = fneg float %v266.i.i
  %13 = tail call i32 @__nvvm_reflect(ptr nonnull @.str) #10
  %.not.i13.i.i = icmp eq i32 %13, 0
  %14 = tail call float @llvm.nvvm.fabs.ftz.f32(float %v255.i.i)
  %15 = tail call float @llvm.nvvm.fabs.f32(float %v255.i.i)
  %.0.i14.i.i = select i1 %.not.i13.i.i, float %15, float %14
  %16 = tail call float @llvm.nvvm.fabs.ftz.f32(float %v107.i.i)
  %17 = tail call float @llvm.nvvm.fabs.f32(float %v107.i.i)
  %.02.i.i.i = select i1 %.not.i13.i.i, float %17, float %16
  %18 = fcmp ogt float %.02.i.i.i, %.0.i14.i.i
  %t3.0.i.i.i = select i1 %18, float %.02.i.i.i, float %.0.i14.i.i
  %t4.0.i.i.i = select i1 %18, float %.0.i14.i.i, float %.02.i.i.i
  br i1 %.not.i13.i.i, label %21, label %19

19:                                               ; preds = %bb2.i.i
  %20 = tail call float @llvm.nvvm.div.rn.ftz.f(float %t4.0.i.i.i, float %t3.0.i.i.i) #10
  br label %__nv_fdiv_rn.exit.i.i.i

21:                                               ; preds = %bb2.i.i
  %22 = tail call float @llvm.nvvm.div.rn.f(float %t4.0.i.i.i, float %t3.0.i.i.i) #10
  br label %__nv_fdiv_rn.exit.i.i.i

__nv_fdiv_rn.exit.i.i.i:                          ; preds = %21, %19
  %.03.i.i.i = phi float [ %20, %19 ], [ %22, %21 ]
  %23 = fmul float %.03.i.i.i, %.03.i.i.i
  %24 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3F666E2160000000, float %23, float 0xBF900EE900000000) #10
  %25 = tail call float @llvm.fma.f32(float %23, float 0x3F666E2160000000, float 0xBF900EE900000000)
  %.04.i.i.i = select i1 %.not.i13.i.i, float %25, float %24
  %26 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.04.i.i.i, float %23, float 0x3FA59B5640000000) #10
  %27 = tail call float @llvm.fma.f32(float %.04.i.i.i, float %23, float 0x3FA59B5640000000)
  %.05.i.i.i = select i1 %.not.i13.i.i, float %27, float %26
  %28 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.05.i.i.i, float %23, float 0xBFB325A200000000) #10
  %29 = tail call float @llvm.fma.f32(float %.05.i.i.i, float %23, float 0xBFB325A200000000)
  %.06.i.i.i = select i1 %.not.i13.i.i, float %29, float %28
  %30 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.06.i.i.i, float %23, float 0x3FBB3D4D80000000) #10
  %31 = tail call float @llvm.fma.f32(float %.06.i.i.i, float %23, float 0x3FBB3D4D80000000)
  %.08.i.i.i = select i1 %.not.i13.i.i, float %31, float %30
  %32 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.08.i.i.i, float %23, float 0xBFC22F9620000000) #10
  %33 = tail call float @llvm.fma.f32(float %.08.i.i.i, float %23, float 0xBFC22F9620000000)
  %.09.i.i.i = select i1 %.not.i13.i.i, float %33, float %32
  %34 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.09.i.i.i, float %23, float 0x3FC9979C00000000) #10
  %35 = tail call float @llvm.fma.f32(float %.09.i.i.i, float %23, float 0x3FC9979C00000000)
  %.010.i.i.i = select i1 %.not.i13.i.i, float %35, float %34
  %36 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.010.i.i.i, float %23, float 0xBFD5554FA0000000) #10
  %37 = tail call float @llvm.fma.f32(float %.010.i.i.i, float %23, float 0xBFD5554FA0000000)
  %.011.i.i.i = select i1 %.not.i13.i.i, float %37, float %36
  %38 = fmul float %23, %.011.i.i.i
  %39 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %38, float %.03.i.i.i, float %.03.i.i.i) #10
  %40 = tail call float @llvm.fma.f32(float %38, float %.03.i.i.i, float %.03.i.i.i)
  %.012.i.i.i = select i1 %.not.i13.i.i, float %40, float %39
  %41 = bitcast float %v255.i.i to i32
  %42 = icmp slt i32 %41, 0
  br i1 %18, label %43, label %49

43:                                               ; preds = %__nv_fdiv_rn.exit.i.i.i
  br i1 %42, label %__internal_fmad.exit.i.i.i, label %__internal_fmad.exit2.i.i.i

__internal_fmad.exit.i.i.i:                       ; preds = %43
  %44 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3FEDDCB020000000, float 0x3FFAEE9D60000000, float %.012.i.i.i) #10
  %45 = tail call float @llvm.fma.f32(float 0x3FEDDCB020000000, float 0x3FFAEE9D60000000, float %.012.i.i.i)
  %.013.i.i.i = select i1 %.not.i13.i.i, float %45, float %44
  br label %__internal_fmad.exit4.i.i.i

__internal_fmad.exit2.i.i.i:                      ; preds = %43
  %46 = fneg float %.012.i.i.i
  %47 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3FEDDCB020000000, float 0x3FFAEE9D60000000, float %46) #10
  %48 = tail call float @llvm.fma.f32(float 0x3FEDDCB020000000, float 0x3FFAEE9D60000000, float %46)
  %.014.i.i.i = select i1 %.not.i13.i.i, float %48, float %47
  br label %__internal_fmad.exit4.i.i.i

49:                                               ; preds = %__nv_fdiv_rn.exit.i.i.i
  %50 = fneg float %.012.i.i.i
  %51 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3FFDDCB020000000, float 0x3FFAEE9D60000000, float %50) #10
  %52 = tail call float @llvm.fma.f32(float 0x3FFDDCB020000000, float 0x3FFAEE9D60000000, float %50)
  %.07.i.i.i = select i1 %.not.i13.i.i, float %52, float %51
  %spec.select.i.i = select i1 %42, float %.07.i.i.i, float %.012.i.i.i
  br label %__internal_fmad.exit4.i.i.i

__internal_fmad.exit4.i.i.i:                      ; preds = %49, %__internal_fmad.exit2.i.i.i, %__internal_fmad.exit.i.i.i
  %t0.2.i.i.i = phi float [ %.014.i.i.i, %__internal_fmad.exit2.i.i.i ], [ %.013.i.i.i, %__internal_fmad.exit.i.i.i ], [ %spec.select.i.i, %49 ]
  %53 = fcmp oeq float %t3.0.i.i.i, 0.000000e+00
  %54 = select i1 %42, float 0x400921FB60000000, float 0.000000e+00
  %55 = fcmp oeq float %.0.i14.i.i, %.02.i.i.i
  %56 = select i1 %42, float 0x4002D97C80000000, float 0x3FE921FB60000000
  %t0.3.i.i.i = select i1 %55, float %56, float %t0.2.i.i.i
  %t0.4.i.i.i = select i1 %53, float %54, float %t0.3.i.i.i
  %57 = fadd float %.0.i14.i.i, %.02.i.i.i
  %58 = tail call float @llvm.nvvm.fabs.ftz.f32(float %57)
  %59 = tail call float @llvm.nvvm.fabs.f32(float %57)
  %.01.i.i.i = select i1 %.not.i13.i.i, float %59, float %58
  %60 = fcmp uno float %.01.i.i.i, 0.000000e+00
  %61 = tail call float @llvm.copysign.f32(float %t0.4.i.i.i, float %v107.i.i) #10
  %t0.5.i.i.i = select i1 %60, float %57, float %61
  %v272.i.i = fmul contract float %v125.i, 5.000000e-01
  %v273.i.i = fmul contract float %v272.i.i, %v269.i.i
  %v276.i.i = fmul contract float %v129.i, %v151.unpack68.i
  %v277.i.i = fadd contract float %v276.i.i, %t0.5.i.i.i
  call void @llvm.lifetime.start.p0(ptr nonnull %result.i.i.i.i.i.i.i)
  %62 = fmul float %v277.i.i, 0x3FE45F3060000000
  %63 = tail call i32 @llvm.nvvm.f2i.rn.ftz(float %62) #10
  %64 = tail call i32 @llvm.nvvm.f2i.rn(float %62) #10
  %.01.i.i.i.i = select i1 %.not.i13.i.i, i32 %64, i32 %63
  %65 = sitofp i32 %.01.i.i.i.i to float
  %66 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %65, float 0xBFF921FB40000000, float %v277.i.i) #10
  %67 = tail call float @llvm.fma.f32(float %65, float 0xBFF921FB40000000, float %v277.i.i)
  %.02.i.i.i.i = select i1 %.not.i13.i.i, float %67, float %66
  %68 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %65, float 0xBE74442D00000000, float %.02.i.i.i.i) #10
  %69 = tail call float @llvm.fma.f32(float %65, float 0xBE74442D00000000, float %.02.i.i.i.i)
  %.03.i.i.i.i = select i1 %.not.i13.i.i, float %69, float %68
  %70 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %65, float 0xBCF84698A0000000, float %.03.i.i.i.i) #10
  %71 = tail call float @llvm.fma.f32(float %65, float 0xBCF84698A0000000, float %.03.i.i.i.i)
  %.04.i.i.i.i = select i1 %.not.i13.i.i, float %71, float %70
  %72 = tail call float @llvm.nvvm.fabs.ftz.f32(float %v277.i.i)
  %73 = tail call float @llvm.nvvm.fabs.f32(float %v277.i.i)
  %.06.i.i.i.i = select i1 %.not.i13.i.i, float %73, float %72
  %74 = fcmp ult float %.06.i.i.i.i, 1.056150e+05
  br i1 %74, label %__nv_sinf.exit.i.i.i, label %__nv_isinff.exit.i.i.i.i.i.i

__nv_isinff.exit.i.i.i.i.i.i:                     ; preds = %__internal_fmad.exit4.i.i.i
  %75 = fcmp oeq float %.06.i.i.i.i, 0x7FF0000000000000
  br i1 %75, label %__nv_fmul_rn.exit.i.i.i.i.i.i, label %78

__nv_fmul_rn.exit.i.i.i.i.i.i:                    ; preds = %__nv_isinff.exit.i.i.i.i.i.i
  %76 = tail call float @llvm.nvvm.mul.rn.ftz.f(float %v277.i.i, float 0.000000e+00) #10
  %77 = tail call float @llvm.nvvm.mul.rn.f(float %v277.i.i, float 0.000000e+00) #10
  %.08.i.i.i.i = select i1 %.not.i13.i.i, float %77, float %76
  br label %__nv_sinf.exit.i.i.i

78:                                               ; preds = %__nv_isinff.exit.i.i.i.i.i.i
  %79 = bitcast float %v277.i.i to i32
  %80 = shl i32 %79, 8
  %81 = or i32 %80, -2147483648
  %82 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 1011060801, i32 %81, i32 0) #11, !srcloc !2
  %83 = extractvalue { i32, i32 } %82, 0
  %84 = extractvalue { i32, i32 } %82, 1
  store i32 %83, ptr %result.i.i.i.i.i.i.i, align 4
  %85 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -614296167, i32 %81, i32 %84) #11, !srcloc !2
  %86 = extractvalue { i32, i32 } %85, 0
  %87 = extractvalue { i32, i32 } %85, 1
  store i32 %86, ptr %0, align 4
  %88 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -181084736, i32 %81, i32 %87) #11, !srcloc !2
  %89 = extractvalue { i32, i32 } %88, 0
  %90 = extractvalue { i32, i32 } %88, 1
  store i32 %89, ptr %1, align 4
  %91 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -64530479, i32 %81, i32 %90) #11, !srcloc !2
  %92 = extractvalue { i32, i32 } %91, 0
  %93 = extractvalue { i32, i32 } %91, 1
  store i32 %92, ptr %2, align 4
  %94 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 1313084713, i32 %81, i32 %93) #11, !srcloc !2
  %95 = extractvalue { i32, i32 } %94, 0
  %96 = extractvalue { i32, i32 } %94, 1
  store i32 %95, ptr %3, align 4
  %97 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -1560706194, i32 %81, i32 %96) #11, !srcloc !2
  %98 = extractvalue { i32, i32 } %97, 0
  %99 = extractvalue { i32, i32 } %97, 1
  store i32 %98, ptr %4, align 4
  %100 = lshr i32 %79, 23
  %101 = and i32 %100, 224
  %102 = add nsw i32 %101, -128
  %103 = lshr exact i32 %102, 5
  store i32 %99, ptr %5, align 4
  %104 = sub nsw i32 6, %103
  %105 = sext i32 %104 to i64
  %106 = getelementptr inbounds i32, ptr %result.i.i.i.i.i.i.i, i64 %105
  %107 = load i32, ptr %106, align 4
  %108 = sub nsw i32 5, %103
  %109 = sext i32 %108 to i64
  %110 = getelementptr inbounds i32, ptr %result.i.i.i.i.i.i.i, i64 %109
  %111 = load i32, ptr %110, align 4
  %112 = freeze i32 %111
  %113 = and i32 %79, 260046848
  %.not8.i.i.i.i = icmp eq i32 %113, 0
  br i1 %.not8.i.i.i.i, label %__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i, label %114

114:                                              ; preds = %78
  %115 = sub nsw i32 4, %103
  %116 = sext i32 %115 to i64
  %117 = getelementptr inbounds i32, ptr %result.i.i.i.i.i.i.i, i64 %116
  %118 = load i32, ptr %117, align 4
  %119 = tail call i32 @llvm.fshl.i32(i32 %112, i32 %118, i32 %100)
  br label %__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i

__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i: ; preds = %114, %78
  %lo.i.i.i.0.i.i.i.i = phi i32 [ %119, %114 ], [ %112, %78 ]
  %120 = tail call i32 @llvm.fshl.i32(i32 %107, i32 %112, i32 %100)
  %121 = lshr i32 %120, 30
  %122 = tail call i32 @llvm.fshl.i32(i32 %120, i32 %lo.i.i.i.0.i.i.i.i, i32 2)
  %123 = shl i32 %lo.i.i.i.0.i.i.i.i, 2
  %124 = lshr i32 %122, 31
  %125 = add nuw nsw i32 %124, %121
  %126 = sub nsw i32 0, %125
  %.not911.i.i.i.i = icmp slt i32 %79, 0
  %spec.select.i.i.i.i = select i1 %.not911.i.i.i.i, i32 %126, i32 %125
  %127 = xor i32 %122, %79
  %.lobit.i.i.i.i = ashr i32 %122, 31
  %hi.i.i.i.2.i.i.i.i = xor i32 %.lobit.i.i.i.i, %122
  %lo.i.i.i.1.i.i.i.i = xor i32 %.lobit.i.i.i.i, %123
  %128 = zext i32 %hi.i.i.i.2.i.i.i.i to i64
  %129 = shl nuw i64 %128, 32
  %130 = zext i32 %lo.i.i.i.1.i.i.i.i to i64
  %131 = or disjoint i64 %129, %130
  %132 = sitofp i64 %131 to double
  %133 = fmul double %132, 0x3BF921FB54442D19
  %134 = fptrunc double %133 to float
  %135 = fneg float %134
  %.not1314.i.i.i.i = icmp slt i32 %127, 0
  %r.i.i.i.0.i.i.i.i = select i1 %.not1314.i.i.i.i, float %135, float %134
  br label %__nv_sinf.exit.i.i.i

__nv_sinf.exit.i.i.i:                             ; preds = %__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i, %__nv_fmul_rn.exit.i.i.i.i.i.i, %__internal_fmad.exit4.i.i.i
  %i.i.1.i.i.i.i = phi i32 [ %.01.i.i.i.i, %__internal_fmad.exit4.i.i.i ], [ 0, %__nv_fmul_rn.exit.i.i.i.i.i.i ], [ %spec.select.i.i.i.i, %__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i ]
  %t.i.i.1.i.i.i.i = phi float [ %.04.i.i.i.i, %__internal_fmad.exit4.i.i.i ], [ %.08.i.i.i.i, %__nv_fmul_rn.exit.i.i.i.i.i.i ], [ %r.i.i.i.0.i.i.i.i, %__internal_trig_reduction_slowpath.exit.i.i.i.i.i.i ]
  call void @llvm.lifetime.end.p0(ptr nonnull %result.i.i.i.i.i.i.i)
  call void @llvm.lifetime.start.p0(ptr nonnull %result.i.i.i.i1.i.i.i)
  br i1 %74, label %nexus_aero_model3d__coefficients.exit.i.i, label %__nv_isinff.exit.i.i.i8.i.i.i

__nv_isinff.exit.i.i.i8.i.i.i:                    ; preds = %__nv_sinf.exit.i.i.i
  %136 = fcmp oeq float %.06.i.i.i.i, 0x7FF0000000000000
  br i1 %136, label %__nv_fmul_rn.exit.i.i.i34.i.i.i, label %139

__nv_fmul_rn.exit.i.i.i34.i.i.i:                  ; preds = %__nv_isinff.exit.i.i.i8.i.i.i
  %137 = tail call float @llvm.nvvm.mul.rn.ftz.f(float %v277.i.i, float 0.000000e+00) #10
  %138 = tail call float @llvm.nvvm.mul.rn.f(float %v277.i.i, float 0.000000e+00) #10
  %.08.i35.i.i.i = select i1 %.not.i13.i.i, float %138, float %137
  br label %nexus_aero_model3d__coefficients.exit.i.i

139:                                              ; preds = %__nv_isinff.exit.i.i.i8.i.i.i
  %140 = bitcast float %v277.i.i to i32
  %141 = shl i32 %140, 8
  %142 = or i32 %141, -2147483648
  %143 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 1011060801, i32 %142, i32 0) #11, !srcloc !2
  %144 = extractvalue { i32, i32 } %143, 0
  %145 = extractvalue { i32, i32 } %143, 1
  store i32 %144, ptr %result.i.i.i.i1.i.i.i, align 4
  %146 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -614296167, i32 %142, i32 %145) #11, !srcloc !2
  %147 = extractvalue { i32, i32 } %146, 0
  %148 = extractvalue { i32, i32 } %146, 1
  store i32 %147, ptr %6, align 4
  %149 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -181084736, i32 %142, i32 %148) #11, !srcloc !2
  %150 = extractvalue { i32, i32 } %149, 0
  %151 = extractvalue { i32, i32 } %149, 1
  store i32 %150, ptr %7, align 4
  %152 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -64530479, i32 %142, i32 %151) #11, !srcloc !2
  %153 = extractvalue { i32, i32 } %152, 0
  %154 = extractvalue { i32, i32 } %152, 1
  store i32 %153, ptr %8, align 4
  %155 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 1313084713, i32 %142, i32 %154) #11, !srcloc !2
  %156 = extractvalue { i32, i32 } %155, 0
  %157 = extractvalue { i32, i32 } %155, 1
  store i32 %156, ptr %9, align 4
  %158 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 -1560706194, i32 %142, i32 %157) #11, !srcloc !2
  %159 = extractvalue { i32, i32 } %158, 0
  %160 = extractvalue { i32, i32 } %158, 1
  store i32 %159, ptr %10, align 4
  %161 = lshr i32 %140, 23
  %162 = and i32 %161, 224
  %163 = add nsw i32 %162, -128
  %164 = lshr exact i32 %163, 5
  store i32 %160, ptr %11, align 4
  %165 = sub nsw i32 6, %164
  %166 = sext i32 %165 to i64
  %167 = getelementptr inbounds i32, ptr %result.i.i.i.i1.i.i.i, i64 %166
  %168 = load i32, ptr %167, align 4
  %169 = sub nsw i32 5, %164
  %170 = sext i32 %169 to i64
  %171 = getelementptr inbounds i32, ptr %result.i.i.i.i1.i.i.i, i64 %170
  %172 = load i32, ptr %171, align 4
  %173 = freeze i32 %172
  %174 = and i32 %140, 260046848
  %.not8.i11.i.i.i = icmp eq i32 %174, 0
  br i1 %.not8.i11.i.i.i, label %__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i, label %175

175:                                              ; preds = %139
  %176 = sub nsw i32 4, %164
  %177 = sext i32 %176 to i64
  %178 = getelementptr inbounds i32, ptr %result.i.i.i.i1.i.i.i, i64 %177
  %179 = load i32, ptr %178, align 4
  %180 = tail call i32 @llvm.fshl.i32(i32 %173, i32 %179, i32 %161)
  br label %__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i

__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i: ; preds = %175, %139
  %lo.i.i.i.0.i14.i.i.i = phi i32 [ %180, %175 ], [ %173, %139 ]
  %181 = tail call i32 @llvm.fshl.i32(i32 %168, i32 %173, i32 %161)
  %182 = lshr i32 %181, 30
  %183 = tail call i32 @llvm.fshl.i32(i32 %181, i32 %lo.i.i.i.0.i14.i.i.i, i32 2)
  %184 = shl i32 %lo.i.i.i.0.i14.i.i.i, 2
  %185 = lshr i32 %183, 31
  %186 = add nuw nsw i32 %185, %182
  %187 = sub nsw i32 0, %186
  %.not911.i15.i.i.i = icmp slt i32 %140, 0
  %spec.select.i16.i.i.i = select i1 %.not911.i15.i.i.i, i32 %187, i32 %186
  %188 = xor i32 %183, %140
  %.lobit.i17.i.i.i = ashr i32 %183, 31
  %hi.i.i.i.2.i18.i.i.i = xor i32 %.lobit.i17.i.i.i, %183
  %lo.i.i.i.1.i20.i.i.i = xor i32 %.lobit.i17.i.i.i, %184
  %189 = zext i32 %hi.i.i.i.2.i18.i.i.i to i64
  %190 = shl nuw i64 %189, 32
  %191 = zext i32 %lo.i.i.i.1.i20.i.i.i to i64
  %192 = or disjoint i64 %190, %191
  %193 = sitofp i64 %192 to double
  %194 = fmul double %193, 0x3BF921FB54442D19
  %195 = fptrunc double %194 to float
  %196 = fneg float %195
  %.not1314.i21.i.i.i = icmp slt i32 %188, 0
  %r.i.i.i.0.i22.i.i.i = select i1 %.not1314.i21.i.i.i, float %196, float %195
  br label %nexus_aero_model3d__coefficients.exit.i.i

nexus_aero_model3d__coefficients.exit.i.i:        ; preds = %__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i, %__nv_fmul_rn.exit.i.i.i34.i.i.i, %__nv_sinf.exit.i.i.i
  %i.i.1.i23.i.i.i = phi i32 [ %.01.i.i.i.i, %__nv_sinf.exit.i.i.i ], [ 0, %__nv_fmul_rn.exit.i.i.i34.i.i.i ], [ %spec.select.i16.i.i.i, %__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i ]
  %t.i.i.1.i24.i.i.i = phi float [ %.04.i.i.i.i, %__nv_sinf.exit.i.i.i ], [ %.08.i35.i.i.i, %__nv_fmul_rn.exit.i.i.i34.i.i.i ], [ %r.i.i.i.0.i22.i.i.i, %__internal_trig_reduction_slowpath.exit.i.i.i12.i.i.i ]
  %197 = and i32 %i.i.1.i.i.i.i, 2
  %.not16.i.i.i.i = icmp eq i32 %197, 0
  %198 = and i32 %i.i.1.i.i.i.i, 1
  %.not15.i.i.i.i = icmp eq i32 %198, 0
  %199 = tail call float @llvm.nvvm.mul.rn.f(float %t.i.i.1.i.i.i.i, float %t.i.i.1.i.i.i.i) #10
  %200 = tail call float @llvm.nvvm.mul.rn.ftz.f(float %t.i.i.1.i.i.i.i, float %t.i.i.1.i.i.i.i) #10
  %.011.i.i.i.i = select i1 %.not.i13.i.i, float %199, float %200
  %201 = tail call float @llvm.fma.f32(float %.011.i.i.i.i, float 0x3EF9758000000000, float 0xBF56C0FDA0000000)
  %202 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3EF9758000000000, float %.011.i.i.i.i, float 0xBF56C0FDA0000000) #10
  %.013.i.i.i.i = select i1 %.not.i13.i.i, float %201, float %202
  %203 = select i1 %.not15.i.i.i.i, float 0xBF29A82A60000000, float %.013.i.i.i.i
  %204 = select i1 %.not15.i.i.i.i, float 0x3F8110BC80000000, float 0x3FA5555760000000
  %205 = tail call float @llvm.fma.f32(float %203, float %.011.i.i.i.i, float %204)
  %206 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %203, float %.011.i.i.i.i, float %204) #10
  %.010.i.i.i.i = select i1 %.not.i13.i.i, float %205, float %206
  %207 = select i1 %.not15.i.i.i.i, float 0xBFC5555500000000, float 0xBFDFFFFFE0000000
  %208 = tail call float @llvm.fma.f32(float %.010.i.i.i.i, float %.011.i.i.i.i, float %207)
  %209 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.010.i.i.i.i, float %.011.i.i.i.i, float %207) #10
  %.09.i.i.i.i = select i1 %.not.i13.i.i, float %208, float %209
  %210 = select i1 %.not15.i.i.i.i, float %t.i.i.1.i.i.i.i, float 1.000000e+00
  %211 = tail call float @llvm.fma.f32(float %.011.i.i.i.i, float %210, float 0.000000e+00)
  %212 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.011.i.i.i.i, float %210, float 0.000000e+00) #10
  %.012.i.i.i.i = select i1 %.not.i13.i.i, float %211, float %212
  %213 = tail call float @llvm.fma.f32(float %.09.i.i.i.i, float %.012.i.i.i.i, float %210)
  %214 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.09.i.i.i.i, float %.012.i.i.i.i, float %210) #10
  %.05.i.i.i.i = select i1 %.not.i13.i.i, float %213, float %214
  %215 = fsub float 0.000000e+00, %213
  %216 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.05.i.i.i.i, float -1.000000e+00, float 0.000000e+00) #10
  %.0.i.i.i.i = select i1 %.not.i13.i.i, float %215, float %216
  %z.i.i.0.i.i.i.i = select i1 %.not16.i.i.i.i, float %.05.i.i.i.i, float %.0.i.i.i.i
  %v12.i.i.i.i = fadd contract float %v151.unpack62.i, %v277.i.i
  %v13.i.i.i.i = fmul contract float %v151.unpack64.i, %v12.i.i.i.i
  %v8.inv.i7.i.i.i.i = fcmp olt float %v13.i.i.i.i, -8.000000e+01
  %v0.v1.i8.i.i.i.i = select i1 %v8.inv.i7.i.i.i.i, float -8.000000e+01, float %v13.i.i.i.i
  %v12.inv.i9.i.i.i.i = fcmp ogt float %v0.v1.i8.i.i.i.i, 8.000000e+01
  %v14.i10.i.i.i.i = select i1 %v12.inv.i9.i.i.i.i, float 8.000000e+01, float %v0.v1.i8.i.i.i.i
  %217 = tail call float @llvm.fma.f32(float %v14.i10.i.i.i.i, float 0x3F777313A0000000, float 5.000000e-01)
  %218 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i10.i.i.i.i, float 0x3F777313A0000000, float 5.000000e-01) #10
  %.02.i2.i.i.i.i = select i1 %.not.i13.i.i, float %217, float %218
  %219 = tail call float @llvm.nvvm.saturate.f(float %.02.i2.i.i.i.i) #10
  %220 = tail call float @llvm.nvvm.saturate.ftz.f(float %.02.i2.i.i.i.i) #10
  %.03.i3.i.i.i.i = select i1 %.not.i13.i.i, float %219, float %220
  %221 = tail call float @llvm.nvvm.fma.rm.f(float %.03.i3.i.i.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %222 = tail call float @llvm.nvvm.fma.rm.ftz.f(float %.03.i3.i.i.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %.04.i4.i.i.i.i = select i1 %.not.i13.i.i, float %221, float %222
  %223 = fadd float %.04.i4.i.i.i.i, 0xC168000FE0000000
  %224 = fneg float %223
  %225 = tail call float @llvm.fma.f32(float %v14.i10.i.i.i.i, float 0x3FF7154760000000, float %224)
  %226 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i10.i.i.i.i, float 0x3FF7154760000000, float %224) #10
  %.0.i5.i.i.i.i = select i1 %.not.i13.i.i, float %225, float %226
  %227 = tail call float @llvm.fma.f32(float %v14.i10.i.i.i.i, float 0x3E54AE0C00000000, float %.0.i5.i.i.i.i)
  %228 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i10.i.i.i.i, float 0x3E54AE0C00000000, float %.0.i5.i.i.i.i) #10
  %.01.i6.i.i.i.i = select i1 %.not.i13.i.i, float %227, float %228
  %229 = tail call float @llvm.nvvm.ex2.approx.ftz.f32(float %.01.i6.i.i.i.i)
  %230 = bitcast float %.04.i4.i.i.i.i to i32
  %231 = shl i32 %230, 23
  %232 = bitcast i32 %231 to float
  %233 = fmul float %229, %232
  %v7.i.i.i.i = fsub contract float %v277.i.i, %v151.unpack62.i
  %v6.i.i.i.i = fneg float %v151.unpack64.i
  %v8.i.i.i.i = fmul contract float %v7.i.i.i.i, %v6.i.i.i.i
  %v8.inv.i.i.i.i.i = fcmp olt float %v8.i.i.i.i, -8.000000e+01
  %v0.v1.i.i.i.i.i = select i1 %v8.inv.i.i.i.i.i, float -8.000000e+01, float %v8.i.i.i.i
  %v12.inv.i.i.i.i.i = fcmp ogt float %v0.v1.i.i.i.i.i, 8.000000e+01
  %v14.i.i.i.i.i = select i1 %v12.inv.i.i.i.i.i, float 8.000000e+01, float %v0.v1.i.i.i.i.i
  %234 = tail call float @llvm.fma.f32(float %v14.i.i.i.i.i, float 0x3F777313A0000000, float 5.000000e-01)
  %235 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i.i.i.i.i, float 0x3F777313A0000000, float 5.000000e-01) #10
  %.02.i.i.i.i.i = select i1 %.not.i13.i.i, float %234, float %235
  %236 = tail call float @llvm.nvvm.saturate.f(float %.02.i.i.i.i.i) #10
  %237 = tail call float @llvm.nvvm.saturate.ftz.f(float %.02.i.i.i.i.i) #10
  %.03.i.i.i.i.i = select i1 %.not.i13.i.i, float %236, float %237
  %238 = tail call float @llvm.nvvm.fma.rm.f(float %.03.i.i.i.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %239 = tail call float @llvm.nvvm.fma.rm.ftz.f(float %.03.i.i.i.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %.04.i.i.i.i.i = select i1 %.not.i13.i.i, float %238, float %239
  %240 = fadd float %.04.i.i.i.i.i, 0xC168000FE0000000
  %241 = fneg float %240
  %242 = tail call float @llvm.fma.f32(float %v14.i.i.i.i.i, float 0x3FF7154760000000, float %241)
  %243 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i.i.i.i.i, float 0x3FF7154760000000, float %241) #10
  %.0.i.i.i.i.i = select i1 %.not.i13.i.i, float %242, float %243
  %244 = tail call float @llvm.fma.f32(float %v14.i.i.i.i.i, float 0x3E54AE0C00000000, float %.0.i.i.i.i.i)
  %245 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v14.i.i.i.i.i, float 0x3E54AE0C00000000, float %.0.i.i.i.i.i) #10
  %.01.i.i.i.i.i = select i1 %.not.i13.i.i, float %244, float %245
  %246 = tail call float @llvm.nvvm.ex2.approx.ftz.f32(float %.01.i.i.i.i.i)
  %247 = bitcast float %.04.i.i.i.i.i to i32
  %248 = shl i32 %247, 23
  %249 = bitcast i32 %248 to float
  %250 = fmul float %246, %249
  %v15.i.i.i.i = fadd contract float %250, 1.000000e+00
  %v16.i.i.i.i = fadd contract float %233, %v15.i.i.i.i
  %v17.i.i.i.i = fadd contract float %233, 1.000000e+00
  %v18.i.i.i.i = fmul contract float %v17.i.i.i.i, %v15.i.i.i.i
  %v19.i.i.i.i = fdiv contract float %v16.i.i.i.i, %v18.i.i.i.i
  %251 = add i32 %i.i.1.i23.i.i.i, 1
  %252 = tail call float @llvm.nvvm.mul.rn.ftz.f(float %t.i.i.1.i24.i.i.i, float %t.i.i.1.i24.i.i.i) #10
  %253 = tail call float @llvm.nvvm.mul.rn.f(float %t.i.i.1.i24.i.i.i, float %t.i.i.1.i24.i.i.i) #10
  %.011.i25.i.i.i = select i1 %.not.i13.i.i, float %253, float %252
  %254 = and i32 %i.i.1.i23.i.i.i, 1
  %.not15.not.i.i.i.i = icmp eq i32 %254, 0
  %255 = select i1 %.not15.not.i.i.i.i, float 1.000000e+00, float %t.i.i.1.i24.i.i.i
  %256 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.011.i25.i.i.i, float %255, float 0.000000e+00) #10
  %257 = tail call float @llvm.fma.f32(float %.011.i25.i.i.i, float %255, float 0.000000e+00)
  %.012.i26.i.i.i = select i1 %.not.i13.i.i, float %257, float %256
  %258 = tail call float @llvm.nvvm.fma.rn.ftz.f(float 0x3EF9758000000000, float %.011.i25.i.i.i, float 0xBF56C0FDA0000000) #10
  %259 = tail call float @llvm.fma.f32(float %.011.i25.i.i.i, float 0x3EF9758000000000, float 0xBF56C0FDA0000000)
  %.013.i27.i.i.i = select i1 %.not.i13.i.i, float %259, float %258
  %260 = select i1 %.not15.not.i.i.i.i, float 0xBFDFFFFFE0000000, float 0xBFC5555500000000
  %261 = select i1 %.not15.not.i.i.i.i, float 0x3FA5555760000000, float 0x3F8110BC80000000
  %262 = select i1 %.not15.not.i.i.i.i, float %.013.i27.i.i.i, float 0xBF29A82A60000000
  %263 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %262, float %.011.i25.i.i.i, float %261) #10
  %264 = tail call float @llvm.fma.f32(float %262, float %.011.i25.i.i.i, float %261)
  %.010.i28.i.i.i = select i1 %.not.i13.i.i, float %264, float %263
  %265 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.010.i28.i.i.i, float %.011.i25.i.i.i, float %260) #10
  %266 = tail call float @llvm.fma.f32(float %.010.i28.i.i.i, float %.011.i25.i.i.i, float %260)
  %.09.i29.i.i.i = select i1 %.not.i13.i.i, float %266, float %265
  %267 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.09.i29.i.i.i, float %.012.i26.i.i.i, float %255) #10
  %268 = tail call float @llvm.fma.f32(float %.09.i29.i.i.i, float %.012.i26.i.i.i, float %255)
  %.05.i30.i.i.i = select i1 %.not.i13.i.i, float %268, float %267
  %269 = and i32 %251, 2
  %.not16.i31.i.i.i = icmp eq i32 %269, 0
  %270 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %.05.i30.i.i.i, float -1.000000e+00, float 0.000000e+00) #10
  %271 = fsub float 0.000000e+00, %268
  %.0.i32.i.i.i = select i1 %.not.i13.i.i, float %271, float %270
  %z.i.i.0.i33.i.i.i = select i1 %.not16.i31.i.i.i, float %.05.i30.i.i.i, float %.0.i32.i.i.i
  call void @llvm.lifetime.end.p0(ptr nonnull %result.i.i.i.i1.i.i.i)
  %v15.i.i.i = fmul contract float %v151.unpack54.i, %v277.i.i
  %v16.i.i.i = fadd contract float %v151.unpack52.i, %v15.i.i.i
  %v17.i.i.i = fsub contract float 1.000000e+00, %v19.i.i.i.i
  %v18.i.i.i = fmul contract float %v16.i.i.i, %v17.i.i.i
  %v19.i.i.i = fmul contract float %v19.i.i.i.i, 2.000000e+00
  %v20.i.i.i = fmul contract float %z.i.i.0.i.i.i.i, %v19.i.i.i
  %v21.i.i.i = fmul contract float %v20.i.i.i, %z.i.i.0.i33.i.i.i
  %v22.i.i.i = fadd contract float %v18.i.i.i, %v21.i.i.i
  %v27.i170.i.i = fmul contract float %v151.unpack58.i, %v17.i.i.i
  %v28.i171.i.i = fmul contract float %v16.i.i.i, %v27.i170.i.i
  %v29.i172.i.i = fmul contract float %v16.i.i.i, %v28.i171.i.i
  %v30.i173.i.i = fadd contract float %v151.unpack56.i, %v29.i172.i.i
  %v31.i.i.i = fmul contract float %z.i.i.0.i.i.i.i, %v20.i.i.i
  %v32.i.i.i = fadd contract float %v31.i.i.i, %v30.i173.i.i
  %v35.i.i.i = fmul contract float %v151.unpack60.i, %v17.i.i.i
  %v112.i.i = fmul contract float %v67.i81.i.i, %v255.i.i
  %v113.i.i = fmul contract float %v68.i82.i.i, %v255.i.i
  %v114.i.i = fmul contract float %v69.i83.i.i, %v255.i.i
  %v115.i.i = fmul contract float %v67.i163.i.i, %v266.i.i
  %v116.i.i = fmul contract float %v68.i164.i.i, %v266.i.i
  %v117.i.i = fmul contract float %v69.i165.i.i, %v266.i.i
  %v118.i.i = fadd contract float %v112.i.i, %v115.i.i
  %v119.i.i = fadd contract float %v113.i.i, %v116.i.i
  %v120.i.i = fadd contract float %v114.i.i, %v117.i.i
  %272 = tail call i32 @__nvvm_reflect(ptr nonnull @.str.2) #10
  %.not1.i.i.i = icmp eq i32 %272, 0
  br i1 %.not.i13.i.i, label %278, label %273

273:                                              ; preds = %nexus_aero_model3d__coefficients.exit.i.i
  br i1 %.not1.i.i.i, label %276, label %274

274:                                              ; preds = %273
  %275 = tail call float @llvm.nvvm.sqrt.rn.ftz.f(float %v269.i.i) #10
  br label %__nv_sqrtf.exit.i.i

276:                                              ; preds = %273
  %277 = tail call float @llvm.nvvm.sqrt.approx.ftz.f(float %v269.i.i) #10
  br label %__nv_sqrtf.exit.i.i

278:                                              ; preds = %nexus_aero_model3d__coefficients.exit.i.i
  br i1 %.not1.i.i.i, label %281, label %279

279:                                              ; preds = %278
  %280 = tail call float @llvm.nvvm.sqrt.rn.f(float %v269.i.i) #10
  br label %__nv_sqrtf.exit.i.i

281:                                              ; preds = %278
  %282 = tail call float @llvm.nvvm.sqrt.approx.f(float %v269.i.i) #10
  br label %__nv_sqrtf.exit.i.i

__nv_sqrtf.exit.i.i:                              ; preds = %281, %279, %276, %274
  %.0.i.i.i = phi float [ %275, %274 ], [ %277, %276 ], [ %280, %279 ], [ %282, %281 ]
  %v279.i.i = fdiv contract float 1.000000e+00, %.0.i.i.i
  %v280.i.i = fmul contract float %v118.i.i, %v279.i.i
  %v281.i.i = fmul contract float %v119.i.i, %v279.i.i
  %v282.i.i = fmul contract float %v120.i.i, %v279.i.i
  %v289.i.i = fmul contract float %v69.i124.i.i, %v281.i.i
  %v290.i.i = fmul contract float %v68.i123.i.i, %v282.i.i
  %v291.i.i = fsub contract float %v289.i.i, %v290.i.i
  %v292.i.i = fmul contract float %v67.i122.i.i, %v282.i.i
  %v293.i.i = fmul contract float %v69.i124.i.i, %v280.i.i
  %v294.i.i = fsub contract float %v292.i.i, %v293.i.i
  %v295.i.i = fmul contract float %v68.i123.i.i, %v280.i.i
  %v296.i.i = fmul contract float %v67.i122.i.i, %v281.i.i
  %v297.i.i = fsub contract float %v295.i.i, %v296.i.i
  %v300.i.i = fmul contract float %v151.unpack48.i, %v273.i.i
  %v301.i.i = fmul contract float %v300.i.i, %v22.i.i.i
  %v302.i.i = fmul contract float %v301.i.i, %v291.i.i
  %v303.i.i = fmul contract float %v301.i.i, %v294.i.i
  %v304.i.i = fmul contract float %v301.i.i, %v297.i.i
  %v308.i.i = fneg float %v300.i.i
  %v309.i.i = fmul contract float %v32.i.i.i, %v308.i.i
  %v310.i.i = fmul contract float %v309.i.i, %v280.i.i
  %v311.i.i = fmul contract float %v309.i.i, %v281.i.i
  %v312.i.i = fmul contract float %v309.i.i, %v282.i.i
  %v316.i.i = fadd contract float %v310.i.i, %v302.i.i
  %v317.i.i = fadd contract float %v311.i.i, %v303.i.i
  %v318.i.i = fadd contract float %v312.i.i, %v304.i.i
  %v324.i.i = fmul contract float %v151.unpack50.i, %v308.i.i
  %v325.i.i = fmul contract float %v324.i.i, %v35.i.i.i
  %v326.i.i = fmul contract float %v67.i122.i.i, %v325.i.i
  %v327.i.i = fmul contract float %v68.i123.i.i, %v325.i.i
  %v328.i.i = fmul contract float %v69.i124.i.i, %v325.i.i
  %v329.i.i = fmul contract float %v166.i.i, %v318.i.i
  %v330.i.i = fmul contract float %v167.i.i, %v317.i.i
  %v331.i.i = fsub contract float %v329.i.i, %v330.i.i
  %v332.i.i = fmul contract float %v167.i.i, %v316.i.i
  %v333.i.i = fmul contract float %v165.i.i, %v318.i.i
  %v334.i.i = fsub contract float %v332.i.i, %v333.i.i
  %v335.i.i = fmul contract float %v165.i.i, %v317.i.i
  %v336.i.i = fmul contract float %v166.i.i, %v316.i.i
  %v337.i.i = fsub contract float %v335.i.i, %v336.i.i
  %v338.i.i = fadd contract float %v326.i.i, %v331.i.i
  %v339.i.i = fadd contract float %v327.i.i, %v334.i.i
  %v340.i.i = fadd contract float %v328.i.i, %v337.i.i
  br label %nexus_aero_model3d__surface_forces.exit.i

nexus_aero_model3d__surface_forces.exit.i:        ; preds = %__nv_sqrtf.exit.i.i, %bb21.i
  %v122.i.i = phi float [ %v316.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v123.i.i = phi float [ %v317.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v124.i.i = phi float [ %v318.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v125.i.i = phi float [ %v338.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v126.i.i = phi float [ %v339.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v127.i.i = phi float [ %v340.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v128.i.i = phi float [ %v302.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v129.i.i = phi float [ %v303.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v130.i.i = phi float [ %v304.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v131.i.i = phi float [ %v310.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v132.i.i = phi float [ %v311.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v133.i.i = phi float [ %v312.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v134.i.i = phi float [ %t0.5.i.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v135.i.i = phi float [ %v273.i.i, %__nv_sqrtf.exit.i.i ], [ 0.000000e+00, %bb21.i ]
  %v39.i.i171.i = fmul contract float %v38.i.i.i, %v161.unpack93.unpack.i
  %v40.i.i172.i = fmul contract float %v38.i.i.i, %v161.unpack93.unpack111.i
  %v41.i.i173.i = fmul contract float %v38.i.i.i, %v161.unpack93.unpack113.i
  %v42.i.i174.i = fmul contract float %v121.unpack.i, %v161.unpack93.unpack.i
  %v43.i.i175.i = fmul contract float %v121.unpack14.i, %v161.unpack93.unpack111.i
  %v44.i.i176.i = fadd contract float %v42.i.i174.i, %v43.i.i175.i
  %v45.i.i177.i = fmul contract float %v121.unpack16.i, %v161.unpack93.unpack113.i
  %v46.i.i178.i = fadd contract float %v44.i.i176.i, %v45.i.i177.i
  %v47.i.i179.i = fmul contract float %v46.i.i178.i, 2.000000e+00
  %v48.i.i180.i = fmul contract float %v121.unpack.i, %v47.i.i179.i
  %v49.i.i181.i = fmul contract float %v121.unpack14.i, %v47.i.i179.i
  %v50.i.i182.i = fmul contract float %v121.unpack16.i, %v47.i.i179.i
  %v51.i.i183.i = fadd contract float %v39.i.i171.i, %v48.i.i180.i
  %v52.i.i184.i = fadd contract float %v40.i.i172.i, %v49.i.i181.i
  %v53.i.i185.i = fadd contract float %v41.i.i173.i, %v50.i.i182.i
  %v54.i.i186.i = fmul contract float %v121.unpack14.i, %v161.unpack93.unpack113.i
  %v55.i.i187.i = fmul contract float %v121.unpack16.i, %v161.unpack93.unpack111.i
  %v56.i.i188.i = fsub contract float %v54.i.i186.i, %v55.i.i187.i
  %v57.i.i189.i = fmul contract float %v121.unpack16.i, %v161.unpack93.unpack.i
  %v58.i.i190.i = fmul contract float %v121.unpack.i, %v161.unpack93.unpack113.i
  %v59.i.i191.i = fsub contract float %v57.i.i189.i, %v58.i.i190.i
  %v60.i.i192.i = fmul contract float %v121.unpack.i, %v161.unpack93.unpack111.i
  %v61.i.i193.i = fmul contract float %v121.unpack14.i, %v161.unpack93.unpack.i
  %v62.i.i194.i = fsub contract float %v60.i.i192.i, %v61.i.i193.i
  %v64.i.i196.i = fmul contract float %v63.i.i.i, %v56.i.i188.i
  %v65.i.i197.i = fmul contract float %v63.i.i.i, %v59.i.i191.i
  %v66.i.i198.i = fmul contract float %v63.i.i.i, %v62.i.i194.i
  %v67.i.i199.i = fadd contract float %v64.i.i196.i, %v51.i.i183.i
  %v68.i.i200.i = fadd contract float %v65.i.i197.i, %v52.i.i184.i
  %v69.i.i201.i = fadd contract float %v66.i.i198.i, %v53.i.i185.i
  %v39.i18.i.i = fmul contract float %v38.i.i.i, %v161.unpack.unpack.i
  %v40.i19.i.i = fmul contract float %v38.i.i.i, %v161.unpack.unpack106.i
  %v41.i20.i.i = fmul contract float %v38.i.i.i, %v161.unpack.unpack108.i
  %v42.i21.i.i = fmul contract float %v121.unpack.i, %v161.unpack.unpack.i
  %v43.i22.i.i = fmul contract float %v121.unpack14.i, %v161.unpack.unpack106.i
  %v44.i23.i.i = fadd contract float %v42.i21.i.i, %v43.i22.i.i
  %v45.i24.i.i = fmul contract float %v121.unpack16.i, %v161.unpack.unpack108.i
  %v46.i25.i.i = fadd contract float %v44.i23.i.i, %v45.i24.i.i
  %v47.i26.i.i = fmul contract float %v46.i25.i.i, 2.000000e+00
  %v48.i27.i.i = fmul contract float %v121.unpack.i, %v47.i26.i.i
  %v49.i28.i.i = fmul contract float %v121.unpack14.i, %v47.i26.i.i
  %v50.i29.i.i = fmul contract float %v121.unpack16.i, %v47.i26.i.i
  %v51.i30.i.i = fadd contract float %v39.i18.i.i, %v48.i27.i.i
  %v52.i31.i.i = fadd contract float %v40.i19.i.i, %v49.i28.i.i
  %v53.i32.i.i = fadd contract float %v41.i20.i.i, %v50.i29.i.i
  %v54.i33.i.i = fmul contract float %v121.unpack14.i, %v161.unpack.unpack108.i
  %v55.i34.i.i = fmul contract float %v121.unpack16.i, %v161.unpack.unpack106.i
  %v56.i35.i.i = fsub contract float %v54.i33.i.i, %v55.i34.i.i
  %v57.i36.i.i = fmul contract float %v121.unpack16.i, %v161.unpack.unpack.i
  %v58.i37.i.i = fmul contract float %v121.unpack.i, %v161.unpack.unpack108.i
  %v59.i38.i.i = fsub contract float %v57.i36.i.i, %v58.i37.i.i
  %v60.i39.i.i = fmul contract float %v121.unpack.i, %v161.unpack.unpack106.i
  %v61.i40.i.i = fmul contract float %v121.unpack14.i, %v161.unpack.unpack.i
  %v62.i41.i.i = fsub contract float %v60.i39.i.i, %v61.i40.i.i
  %v64.i43.i.i = fmul contract float %v63.i.i.i, %v56.i35.i.i
  %v65.i44.i.i = fmul contract float %v63.i.i.i, %v59.i38.i.i
  %v66.i45.i.i = fmul contract float %v63.i.i.i, %v62.i41.i.i
  %v67.i46.i.i = fadd contract float %v64.i43.i.i, %v51.i30.i.i
  %v68.i47.i.i = fadd contract float %v65.i44.i.i, %v52.i31.i.i
  %v69.i48.i.i = fadd contract float %v66.i45.i.i, %v53.i32.i.i
  %v59.i.i = fadd contract float %v123.unpack.i, %v67.i46.i.i
  %v62.i.i = fadd contract float %v123.unpack21.i, %v68.i47.i.i
  %v65.i202.i = fadd contract float %v123.unpack23.i, %v69.i48.i.i
  %v72.i.i = fmul contract float %v133.i, %v67.i.i199.i
  %v73.i.i = fmul contract float %v133.i, %v68.i.i200.i
  %v74.i.i = fmul contract float %v133.i, %v69.i.i201.i
  %v80.i.i = fneg float %v161.unpack97.i
  %v83.i.i = fmul contract float %v161.unpack95.i, %v80.i.i
  %v84.i.i = fmul contract float %v133.i, %v83.i.i
  %v85.i.i = fmul contract float %v84.i.i, %v67.i.i199.i
  %v86.i.i = fmul contract float %v84.i.i, %v68.i.i200.i
  %v87.i.i = fmul contract float %v84.i.i, %v69.i.i201.i
  %v94.i.i = fsub contract float %v59.i.i, %v127.unpack.i
  %v95.i.i = fsub contract float %v62.i.i, %v127.unpack26.i
  %v96.i.i = fsub contract float %v65.i202.i, %v127.unpack28.i
  %v97.i.i = fmul contract float %v95.i.i, %v74.i.i
  %v98.i.i = fmul contract float %v96.i.i, %v73.i.i
  %v99.i.i = fsub contract float %v97.i.i, %v98.i.i
  %v100.i.i = fmul contract float %v96.i.i, %v72.i.i
  %v101.i.i = fmul contract float %v94.i.i, %v74.i.i
  %v102.i.i = fsub contract float %v100.i.i, %v101.i.i
  %v103.i.i = fmul contract float %v94.i.i, %v73.i.i
  %v104.i.i = fmul contract float %v95.i.i, %v72.i.i
  %v105.i.i = fsub contract float %v103.i.i, %v104.i.i
  %v106.i.i = fadd contract float %v85.i.i, %v99.i.i
  %v107.i203.i = fadd contract float %v86.i.i, %v102.i.i
  %v108.i.i = fadd contract float %v87.i.i, %v105.i.i
  %v81.i = fcmp ugt float %v161.unpack99.i, 0.000000e+00
  br i1 %v81.i, label %bb25.i, label %bb28.i

bb25.i:                                           ; preds = %nexus_aero_model3d__surface_forces.exit.i
  %v183.i = fsub contract float %v129.i, %v137.i
  %v184.i = fneg float %v141.i
  %v185.i = fdiv contract float %v184.i, %v161.unpack99.i
  %283 = tail call i32 @__nvvm_reflect(ptr nonnull @.str) #10
  %.not.i.i = icmp eq i32 %283, 0
  %284 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v185.i, float 0x3F777313A0000000, float 5.000000e-01) #10
  %285 = tail call float @llvm.fma.f32(float %v185.i, float 0x3F777313A0000000, float 5.000000e-01)
  %.02.i.i = select i1 %.not.i.i, float %285, float %284
  %286 = tail call float @llvm.nvvm.saturate.ftz.f(float %.02.i.i) #10
  %287 = tail call float @llvm.nvvm.saturate.f(float %.02.i.i) #10
  %.03.i.i = select i1 %.not.i.i, float %287, float %286
  %288 = tail call float @llvm.nvvm.fma.rm.ftz.f(float %.03.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %289 = tail call float @llvm.nvvm.fma.rm.f(float %.03.i.i, float 2.520000e+02, float 0x4168000020000000) #10
  %.04.i.i = select i1 %.not.i.i, float %289, float %288
  %290 = fadd float %.04.i.i, 0xC168000FE0000000
  %291 = fneg float %290
  %292 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v185.i, float 0x3FF7154760000000, float %291) #10
  %293 = tail call float @llvm.fma.f32(float %v185.i, float 0x3FF7154760000000, float %291)
  %.0.i.i = select i1 %.not.i.i, float %293, float %292
  %294 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v185.i, float 0x3E54AE0C00000000, float %.0.i.i) #10
  %295 = tail call float @llvm.fma.f32(float %v185.i, float 0x3E54AE0C00000000, float %.0.i.i)
  %.01.i.i = select i1 %.not.i.i, float %295, float %294
  %296 = bitcast float %.04.i.i to i32
  %297 = shl i32 %296, 23
  %298 = bitcast i32 %297 to float
  %299 = tail call float @llvm.nvvm.ex2.approx.ftz.f32(float %.01.i.i)
  %300 = fmul float %299, %298
  %v204.i = fsub contract float 1.000000e+00, %300
  %v205.i = fmul contract float %v183.i, %v204.i
  %v206.i = fadd contract float %v137.i, %v205.i
  br label %bb28.i

bb28.i:                                           ; preds = %bb25.i, %nexus_aero_model3d__surface_forces.exit.i
  %v187.i = phi float [ %v206.i, %bb25.i ], [ %v129.i, %nexus_aero_model3d__surface_forces.exit.i ]
  %v208.i = getelementptr inbounds nuw { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v6, i64 %v112.i
  store float %v122.i.i, ptr %v208.i, align 4
  %v208.repack140.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 4
  store float %v123.i.i, ptr %v208.repack140.i, align 4
  %v208.repack142.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 8
  store float %v124.i.i, ptr %v208.repack142.i, align 4
  %v208.repack118.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 12
  store float %v134.i.i, ptr %v208.repack118.i, align 4
  %v208.repack120.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 16
  store float %v125.i.i, ptr %v208.repack120.i, align 4
  %v208.repack120.repack144.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 20
  store float %v126.i.i, ptr %v208.repack120.repack144.i, align 4
  %v208.repack120.repack146.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 24
  store float %v127.i.i, ptr %v208.repack120.repack146.i, align 4
  %v208.repack122.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 28
  store float %v135.i.i, ptr %v208.repack122.i, align 4
  %v208.repack124.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 32
  store float %v128.i.i, ptr %v208.repack124.i, align 4
  %v208.repack124.repack148.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 36
  store float %v129.i.i, ptr %v208.repack124.repack148.i, align 4
  %v208.repack124.repack150.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 40
  store float %v130.i.i, ptr %v208.repack124.repack150.i, align 4
  %v208.repack126.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 44
  store float %v187.i, ptr %v208.repack126.i, align 4
  %v208.repack128.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 48
  store float %v131.i.i, ptr %v208.repack128.i, align 4
  %v208.repack128.repack152.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 52
  store float %v132.i.i, ptr %v208.repack128.repack152.i, align 4
  %v208.repack128.repack154.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 56
  store float %v133.i.i, ptr %v208.repack128.repack154.i, align 4
  %v208.repack130.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 60
  store float 0.000000e+00, ptr %v208.repack130.i, align 4
  %v208.repack132.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 64
  store float %v72.i.i, ptr %v208.repack132.i, align 4
  %v208.repack132.repack156.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 68
  store float %v73.i.i, ptr %v208.repack132.repack156.i, align 4
  %v208.repack132.repack158.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 72
  store float %v74.i.i, ptr %v208.repack132.repack158.i, align 4
  %v208.repack134.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 76
  store float 0.000000e+00, ptr %v208.repack134.i, align 4
  %v208.repack136.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 80
  store float %v106.i.i, ptr %v208.repack136.i, align 4
  %v208.repack136.repack160.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 84
  store float %v107.i203.i, ptr %v208.repack136.repack160.i, align 4
  %v208.repack136.repack162.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 88
  store float %v108.i.i, ptr %v208.repack136.repack162.i, align 4
  %v208.repack138.i = getelementptr inbounds nuw i8, ptr %v208.i, i64 92
  store float 0.000000e+00, ptr %v208.repack138.i, align 4
  br label %_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_.exit

bb29.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb33.i:                                           ; preds = %bb15.i
  tail call void @llvm.trap() #9
  unreachable

bb34.i:                                           ; preds = %bb16.i
  tail call void @llvm.trap() #9
  unreachable

bb35.i:                                           ; preds = %bb17.i
  tail call void @llvm.trap() #9
  unreachable

bb36.i:                                           ; preds = %bb18.i
  tail call void @llvm.trap() #9
  unreachable

bb37.i:                                           ; preds = %bb19.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_.exit: ; preds = %bb20.i, %bb28.i
  %v110 = add i32 %v855, %v83
  %v111.not = icmp ult i32 %v110, %v81
  br i1 %v111.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_.exit, %bb6
  ret void

bb38:                                             ; preds = %bb13.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb40:                                             ; preds = %bb13.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb13.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier.cta.sync.aligned.all(i32) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #1

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #3

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32) #4

; Function Attrs: nofree nosync nounwind memory(none)
declare noundef i32 @__nvvm_reflect(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.rn.ftz.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.ftz.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.rn.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.f2i.rn.ftz(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.f2i.rn(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.ftz.f(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.ftz.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.ftz.f(float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.ftz.f(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.ftz.f(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f32(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.div.rn.ftz.f(float, float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.div.rn.f(float, float) #6

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.copysign.f32(float, float) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #8

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #8

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #7

attributes #0 = { convergent nounwind }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree nosync nounwind memory(none) "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #9 = { convergent }
attributes #10 = { nounwind }
attributes #11 = { nounwind memory(none) }

!llvm.ident = !{!0}
!nvvmir.version = !{!1}

!0 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1 = !{i32 2, i32 0}
!2 = !{i32 33610, i32 33614, i32 33659, i32 33704}
