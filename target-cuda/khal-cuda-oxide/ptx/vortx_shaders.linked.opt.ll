; ModuleID = '/var/home/horto/Projects/nexus/target-cuda/khal-cuda-oxide/ptx/vortx_shaders.linked.ll'
source_filename = "llvm-link"
target datalayout = "e-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@__shared_mem_14 = local_unnamed_addr addrspace(3) global [1040 x float] zeroinitializer, align 4
@__shared_mem_13 = local_unnamed_addr addrspace(3) global [1088 x float] zeroinitializer, align 4
@__shared_mem_12 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_11 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_10 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_9 = local_unnamed_addr addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_8 = local_unnamed_addr addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_7 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_6 = local_unnamed_addr addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_5 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_4 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_3 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_2 = local_unnamed_addr addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_1 = local_unnamed_addr addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_0 = local_unnamed_addr addrspace(3) global [128 x i32] zeroinitializer, align 4
@.str = private unnamed_addr constant [11 x i8] c"__CUDA_FTZ\00", align 1
@llvm.used = appending global [24 x ptr] [ptr @contiguous_cuda_entry_6c8a092756f20c36, ptr @contiguous_with_offset_cuda_entry_730898f1e627395f, ptr @gemm_naive_cuda_entry_7c653b54ed65ef8f, ptr @gemm_tiled_cuda_entry_21aa8599370d695c, ptr @gpu_add_cuda_entry_2a8e78d1ecd9fc94, ptr @gpu_copy_cuda_entry_ffa93d26528da195, ptr @gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a90, ptr @gpu_div_cuda_entry_865343e0959a920e, ptr @gpu_mul_cuda_entry_239868a540f343ef, ptr @gpu_sub_cuda_entry_e94075e99138db0f, ptr @reduce_add_f32_cuda_entry_f78190141748e045, ptr @reduce_add_i32_cuda_entry_bef18bb3c5d9cef1, ptr @reduce_add_u32_cuda_entry_acb034c2382b2864, ptr @reduce_max_f32_cuda_entry_a05c26155a54d6e7, ptr @reduce_max_i32_cuda_entry_38e9e429508b9747, ptr @reduce_max_u32_cuda_entry_1f11ed5faf5641a7, ptr @reduce_min_f32_cuda_entry_acce11c934fa7efe, ptr @reduce_min_i32_cuda_entry_df8859089b3c2372, ptr @reduce_min_u32_cuda_entry_7719dff2e2bb523e, ptr @reduce_mul_f32_cuda_entry_a95c9f8793f56034, ptr @reduce_mul_i32_cuda_entry_9147a409e1cd0ef7, ptr @reduce_mul_u32_cuda_entry_9385d3dbc4636956, ptr @reduce_sq_norm_cuda_entry_0d630c0411aeeebb, ptr @repeat_cuda_entry_136129c3b46edf0e], section "llvm.metadata"

; Function Attrs: convergent nounwind
define ptx_kernel void @contiguous_cuda_entry_6c8a092756f20c36(ptr readonly captures(none) %v0, ptr writeonly captures(none) %v1, i64 %v2, ptr readonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v22 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v106 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v107 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v111 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v112 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v121 = icmp ult i64 %v6, 3
  br i1 %v121, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v33 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v29 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v26 = load i32, ptr %v5, align 4
  %v30 = load i32, ptr %v29, align 4
  %v34 = load i32, ptr %v33, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v71 = phi i32 [ %v34, %bb2 ], [ %v119, %entry ]
  %v70 = phi i32 [ %v30, %bb2 ], [ %v118, %entry ]
  %v69 = phi i32 [ %v26, %bb2 ], [ %v117, %entry ]
  %v72 = mul i32 %v69, %v70
  %v73 = mul i32 %v72, %v71
  %v74 = mul i32 %v117, %v118
  %v75 = mul i32 %v74, %v119
  %v76 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v124 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v128 = mul nuw i32 %v118, %v124
  %reass.add = add nuw i32 %v128, %v123
  %reass.mul = mul i32 %reass.add, %v117
  %v129 = add i32 %reass.mul, %v76
  %v78.not1 = icmp ult i32 %v129, %v73
  br i1 %v78.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v80.not = icmp eq i32 %v69, 0
  %v90.not = icmp eq i32 %v72, 0
  %v26.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v29.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v32.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v55.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v58.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v62.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v66.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  br i1 %v80.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v86.not = icmp eq i32 %v70, 0
  br i1 %v86.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v90.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v772 = phi i32 [ %v102, %bb19 ], [ %v129, %bb13.lr.ph.split.split ]
  %v772.frozen = freeze i32 %v772
  %v69.frozen = freeze i32 %v69
  %v85 = udiv i32 %v772.frozen, %v69.frozen
  %0 = mul i32 %v85, %v69.frozen
  %v82.decomposed = sub i32 %v772.frozen, %0
  %v92 = udiv i32 %v772, %v72
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v82.decomposed, i32 %v111) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb8.i, label %bb2.i

bb2.i:                                            ; preds = %bb13
  %v88 = urem i32 %v85, %v70
  %v27.i = extractvalue { i32, i1 } %v24.i, 0
  %v28.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v88, i32 %v112) #9
  %v29.i = extractvalue { i32, i1 } %v28.i, 1
  br i1 %v29.i, label %bb9.i, label %bb3.i

bb3.i:                                            ; preds = %bb2.i
  %v31.i = extractvalue { i32, i1 } %v28.i, 0
  %v32.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v92, i32 %v113) #9
  %v33.i = extractvalue { i32, i1 } %v32.i, 1
  br i1 %v33.i, label %bb10.i, label %bb4.i

bb4.i:                                            ; preds = %bb3.i
  %v35.i = extractvalue { i32, i1 } %v32.i, 0
  %v44.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v27.i, i32 %v22) #9
  %v45.i = extractvalue { i32, i1 } %v44.i, 1
  br i1 %v45.i, label %bb11.i, label %bb5.i

bb5.i:                                            ; preds = %bb4.i
  %v48.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v31.i, i32 %v106) #9
  %v49.i = extractvalue { i32, i1 } %v48.i, 1
  br i1 %v49.i, label %bb12.i, label %bb6.i

bb6.i:                                            ; preds = %bb5.i
  %v52.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v35.i, i32 %v107) #9
  %v53.i = extractvalue { i32, i1 } %v52.i, 1
  br i1 %v53.i, label %bb13.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v47.i = extractvalue { i32, i1 } %v44.i, 0
  %v25.i.i = load i32, ptr %v0, align 4
  %v27.i.i = load i32, ptr %v26.i.i, align 4
  %v30.i.i = load i32, ptr %v29.i.i, align 4
  %v33.i.i = load i32, ptr %v32.i.i, align 4
  %v28.i.i = mul i32 %v33.i.i, %v30.i.i
  %v31.i.i = mul i32 %v27.i.i, %v25.i.i
  %v34.i.i = mul i32 %v31.i.i, %v28.i.i
  %v36.not.not.i7.i = icmp ult i32 %v47.i, %v34.i.i
  br i1 %v36.not.not.i7.i, label %bb11.i.lr.ph.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_.exit

bb11.i.lr.ph.i:                                   ; preds = %bb7.i
  %v40.i.reass.i = mul i32 %v28.i.i, %v27.i.i
  %v42.not.i.i = icmp eq i32 %v40.i.reass.i, 0
  %v50.not.i.i = icmp eq i32 %v33.i.i, 0
  br i1 %v42.not.i.i, label %bb12.i.i, label %bb11.i.lr.ph.split.i

bb11.i.lr.ph.split.i:                             ; preds = %bb11.i.lr.ph.i
  %v46.not.i.i = icmp eq i32 %v28.i.i, 0
  br i1 %v46.not.i.i, label %bb13.i.i, label %bb11.i.lr.ph.split.split.i

bb11.i.lr.ph.split.split.i:                       ; preds = %bb11.i.lr.ph.split.i
  br i1 %v50.not.i.i, label %bb14.i.i, label %bb11.i.i

bb11.i.i:                                         ; preds = %bb11.i.lr.ph.split.split.i, %bb11.i.i
  %v35.i9.i = phi i32 [ %v82.i10.i, %bb11.i.i ], [ %v47.i, %bb11.i.lr.ph.split.split.i ]
  %v82.i10.i = add i32 %v35.i9.i, 8388480
  %v35.i9.i.frozen = freeze i32 %v35.i9.i
  %v40.i.reass.i.frozen = freeze i32 %v40.i.reass.i
  %v44.i.i = udiv i32 %v35.i9.i.frozen, %v40.i.reass.i.frozen
  %v49.i.i = urem i32 %v35.i9.i, %v28.i.i
  %1 = mul i32 %v44.i.i, %v40.i.reass.i.frozen
  %v45.i.i.decomposed = sub i32 %v35.i9.i.frozen, %1
  %v48.i.i = udiv i32 %v45.i.i.decomposed, %v28.i.i
  %v52.i.i = udiv i32 %v49.i.i, %v33.i.i
  %v53.i.i = urem i32 %v35.i9.i, %v33.i.i
  %v54.i.i = zext i32 %v35.i9.i to i64
  %v56.i.i = load i32, ptr %v55.i.i, align 4
  %v57.i.i = mul i32 %v56.i.i, %v44.i.i
  %v59.i.i = load i32, ptr %v58.i.i, align 4
  %v60.i.i = mul i32 %v59.i.i, %v48.i.i
  %v61.i.i = add i32 %v60.i.i, %v57.i.i
  %v63.i.i = load i32, ptr %v62.i.i, align 4
  %v64.i.i = mul i32 %v63.i.i, %v52.i.i
  %v65.i.i = add i32 %v61.i.i, %v64.i.i
  %v67.i.i = load i32, ptr %v66.i.i, align 4
  %v68.i.i = mul i32 %v67.i.i, %v53.i.i
  %v69.i.i = add i32 %v65.i.i, %v68.i.i
  %v71.i.i = zext i32 %v69.i.i to i64
  %v75.i.i = getelementptr inbounds nuw i32, ptr %v3, i64 %v71.i.i
  %v76.i.i = load i32, ptr %v75.i.i, align 4
  %v78.i.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v54.i.i
  store i32 %v76.i.i, ptr %v78.i.i, align 4
  %v36.not.not.i.i = icmp ult i32 %v82.i10.i, %v34.i.i
  br i1 %v36.not.not.i.i, label %bb11.i.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_.exit

bb12.i.i:                                         ; preds = %bb11.i.lr.ph.i
  tail call void @llvm.trap() #9
  unreachable

bb13.i.i:                                         ; preds = %bb11.i.lr.ph.split.i
  tail call void @llvm.trap() #9
  unreachable

bb14.i.i:                                         ; preds = %bb11.i.lr.ph.split.split.i
  tail call void @llvm.trap() #9
  unreachable

bb8.i:                                            ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb9.i:                                            ; preds = %bb2.i
  tail call void @llvm.trap() #9
  unreachable

bb10.i:                                           ; preds = %bb3.i
  tail call void @llvm.trap() #9
  unreachable

bb11.i:                                           ; preds = %bb4.i
  tail call void @llvm.trap() #9
  unreachable

bb12.i:                                           ; preds = %bb5.i
  tail call void @llvm.trap() #9
  unreachable

bb13.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_.exit: ; preds = %bb11.i.i, %bb7.i
  %v102 = add i32 %v772, %v75
  %v103.not = icmp ult i32 %v102, %v73
  br i1 %v103.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @contiguous_with_offset_cuda_entry_730898f1e627395f(ptr readonly captures(none) %v0, ptr writeonly captures(none) %v1, i64 %v2, ptr readonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v26.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v29.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v32.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v55.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v58.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v62.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v66.i.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb8.i, label %bb2.i

bb2.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v27.i = extractvalue { i32, i1 } %v24.i, 0
  %v28.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v29.i = extractvalue { i32, i1 } %v28.i, 1
  br i1 %v29.i, label %bb9.i, label %bb3.i

bb3.i:                                            ; preds = %bb2.i
  %v31.i = extractvalue { i32, i1 } %v28.i, 0
  %v32.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v33.i = extractvalue { i32, i1 } %v32.i, 1
  br i1 %v33.i, label %bb10.i, label %bb4.i

bb4.i:                                            ; preds = %bb3.i
  %v35.i = extractvalue { i32, i1 } %v32.i, 0
  %v44.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v27.i, i32 %v24) #9
  %v45.i = extractvalue { i32, i1 } %v44.i, 1
  br i1 %v45.i, label %bb11.i, label %bb5.i

bb5.i:                                            ; preds = %bb4.i
  %v48.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v31.i, i32 %v108) #9
  %v49.i = extractvalue { i32, i1 } %v48.i, 1
  br i1 %v49.i, label %bb12.i, label %bb6.i

bb6.i:                                            ; preds = %bb5.i
  %v52.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v35.i, i32 %v109) #9
  %v53.i = extractvalue { i32, i1 } %v52.i, 1
  br i1 %v53.i, label %bb13.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v47.i = extractvalue { i32, i1 } %v44.i, 0
  %v67.i = load i32, ptr %v5, align 4
  %v25.i.i = load i32, ptr %v0, align 4
  %v27.i.i = load i32, ptr %v26.i.i, align 4
  %v30.i.i = load i32, ptr %v29.i.i, align 4
  %v33.i.i = load i32, ptr %v32.i.i, align 4
  %v28.i.i = mul i32 %v33.i.i, %v30.i.i
  %v31.i.i = mul i32 %v27.i.i, %v25.i.i
  %v34.i.i = mul i32 %v31.i.i, %v28.i.i
  %v36.not.not.i7.i = icmp ult i32 %v47.i, %v34.i.i
  br i1 %v36.not.not.i7.i, label %bb11.i.lr.ph.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_.exit

bb11.i.lr.ph.i:                                   ; preds = %bb7.i
  %v40.i.reass.i = mul i32 %v28.i.i, %v27.i.i
  %v42.not.i.i = icmp eq i32 %v40.i.reass.i, 0
  %v50.not.i.i = icmp eq i32 %v33.i.i, 0
  br i1 %v42.not.i.i, label %bb12.i.i, label %bb11.i.lr.ph.split.i

bb11.i.lr.ph.split.i:                             ; preds = %bb11.i.lr.ph.i
  %v46.not.i.i = icmp eq i32 %v28.i.i, 0
  br i1 %v46.not.i.i, label %bb13.i.i, label %bb11.i.lr.ph.split.split.i

bb11.i.lr.ph.split.split.i:                       ; preds = %bb11.i.lr.ph.split.i
  br i1 %v50.not.i.i, label %bb14.i.i, label %bb11.i.i

bb11.i.i:                                         ; preds = %bb11.i.lr.ph.split.split.i, %bb11.i.i
  %v35.i9.i = phi i32 [ %v82.i10.i, %bb11.i.i ], [ %v47.i, %bb11.i.lr.ph.split.split.i ]
  %v82.i10.i = add i32 %v35.i9.i, 8388480
  %v35.i9.i.frozen = freeze i32 %v35.i9.i
  %v40.i.reass.i.frozen = freeze i32 %v40.i.reass.i
  %v44.i.i = udiv i32 %v35.i9.i.frozen, %v40.i.reass.i.frozen
  %v49.i.i = urem i32 %v35.i9.i, %v28.i.i
  %1 = mul i32 %v44.i.i, %v40.i.reass.i.frozen
  %v45.i.i.decomposed = sub i32 %v35.i9.i.frozen, %1
  %v48.i.i = udiv i32 %v45.i.i.decomposed, %v28.i.i
  %v52.i.i = udiv i32 %v49.i.i, %v33.i.i
  %v53.i.i = urem i32 %v35.i9.i, %v33.i.i
  %v54.i.i = zext i32 %v35.i9.i to i64
  %v56.i.i = load i32, ptr %v55.i.i, align 4
  %v57.i.i = mul i32 %v56.i.i, %v44.i.i
  %v59.i.i = load i32, ptr %v58.i.i, align 4
  %v60.i.i = mul i32 %v59.i.i, %v48.i.i
  %v63.i.i = load i32, ptr %v62.i.i, align 4
  %v64.i.i = mul i32 %v63.i.i, %v52.i.i
  %v67.i.i = load i32, ptr %v66.i.i, align 4
  %v68.i.i = mul i32 %v67.i.i, %v53.i.i
  %v61.i.i = add i32 %v57.i.i, %v67.i
  %v65.i.i = add i32 %v61.i.i, %v60.i.i
  %v69.i.i = add i32 %v65.i.i, %v64.i.i
  %v70.i.i = add i32 %v69.i.i, %v68.i.i
  %v71.i.i = zext i32 %v70.i.i to i64
  %v75.i.i = getelementptr inbounds nuw i32, ptr %v3, i64 %v71.i.i
  %v76.i.i = load i32, ptr %v75.i.i, align 4
  %v78.i.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v54.i.i
  store i32 %v76.i.i, ptr %v78.i.i, align 4
  %v36.not.not.i.i = icmp ult i32 %v82.i10.i, %v34.i.i
  br i1 %v36.not.not.i.i, label %bb11.i.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_.exit

bb12.i.i:                                         ; preds = %bb11.i.lr.ph.i
  tail call void @llvm.trap() #9
  unreachable

bb13.i.i:                                         ; preds = %bb11.i.lr.ph.split.i
  tail call void @llvm.trap() #9
  unreachable

bb14.i.i:                                         ; preds = %bb11.i.lr.ph.split.split.i
  tail call void @llvm.trap() #9
  unreachable

bb8.i:                                            ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb9.i:                                            ; preds = %bb2.i
  tail call void @llvm.trap() #9
  unreachable

bb10.i:                                           ; preds = %bb3.i
  tail call void @llvm.trap() #9
  unreachable

bb11.i:                                           ; preds = %bb4.i
  tail call void @llvm.trap() #9
  unreachable

bb12.i:                                           ; preds = %bb5.i
  tail call void @llvm.trap() #9
  unreachable

bb13.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_.exit: ; preds = %bb11.i.i, %bb7.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gemm_naive_cuda_entry_7c653b54ed65ef8f(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr readonly captures(none) %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6, ptr readonly captures(none) %v7, i64 %v8, ptr readonly captures(none) %v9, i64 %v10) #0 {
entry:
  %v31 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v128 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v130 = icmp ult i64 %v10, 3
  br i1 %v130, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v42 = getelementptr inbounds nuw i8, ptr %v9, i64 8
  %v38 = getelementptr inbounds nuw i8, ptr %v9, i64 4
  %v35 = load i32, ptr %v9, align 4
  %v39 = load i32, ptr %v38, align 4
  %v43 = load i32, ptr %v42, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v80 = phi i32 [ %v43, %bb2 ], [ %v128, %entry ]
  %v79 = phi i32 [ %v39, %bb2 ], [ %v127, %entry ]
  %v78 = phi i32 [ %v35, %bb2 ], [ %v126, %entry ]
  %v81 = mul i32 %v78, %v79
  %v82 = mul i32 %v81, %v80
  %v83 = mul i32 %v126, %v127
  %v84 = mul i32 %v83, %v128
  %v85 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v132 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v133 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v137 = mul nuw i32 %v127, %v133
  %reass.add = add nuw i32 %v137, %v132
  %reass.mul = mul i32 %reass.add, %v126
  %v138 = add i32 %reass.mul, %v85
  %v87.not1 = icmp ult i32 %v138, %v82
  br i1 %v87.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v89.not = icmp eq i32 %v78, 0
  %v99.not = icmp eq i32 %v81, 0
  %v149.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v1, i64 12
  %v98.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v101.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v105.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v109.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v46.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v49.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v53.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v57.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v2, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v2, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v2, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v2, i64 28
  br i1 %v89.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v95.not = icmp eq i32 %v79, 0
  br i1 %v95.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v99.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v862 = phi i32 [ %v111, %bb19 ], [ %v138, %bb13.lr.ph.split.split ]
  %v862.frozen = freeze i32 %v862
  %v78.frozen = freeze i32 %v78
  %v94 = udiv i32 %v862.frozen, %v78.frozen
  %0 = mul i32 %v94, %v78.frozen
  %v91.decomposed = sub i32 %v862.frozen, %0
  %v101 = udiv i32 %v862, %v81
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v91.decomposed, i32 %v120) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb25.i, label %bb11.i

bb2.i:                                            ; preds = %bb16.i
  %v30.i = load i32, ptr %v0, align 4
  %v32.not13.not.i = icmp eq i32 %v30.i, 0
  br i1 %v32.not13.not.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit, label %bb20.i

bb9.i.loopexit.unr-lcssa:                         ; preds = %bb24.i
  %lcmp.mod.not = icmp eq i32 %xtraiter, 0
  br i1 %lcmp.mod.not, label %bb9.i, label %bb24.i.epil.preheader

bb24.i.epil.preheader:                            ; preds = %bb9.i.loopexit.unr-lcssa, %bb24.lr.ph.i
  %v4012.i.epil.init = phi i32 [ 0, %bb24.lr.ph.i ], [ %v178.i.1, %bb9.i.loopexit.unr-lcssa ]
  %v3911.i.epil.init = phi float [ 0.000000e+00, %bb24.lr.ph.i ], [ %v95.i.1, %bb9.i.loopexit.unr-lcssa ]
  %lcmp.mod4 = icmp ne i32 %xtraiter, 0
  tail call void @llvm.assume(i1 %lcmp.mod4)
  %v59.i.epil = mul i32 %v4012.i.epil.init, %v58.i
  %v60.i.epil = add i32 %v56.i, %v59.i.epil
  %v72.i.epil = mul i32 %v4012.i.epil.init, %v71.i
  %v77.reass.i.epil = add i32 %invariant.op.i, %v72.i.epil
  %v80.i.epil = zext i32 %v60.i.epil to i64
  %v84.i.epil = getelementptr inbounds nuw float, ptr %v5, i64 %v80.i.epil
  %v85.i.epil = load float, ptr %v84.i.epil, align 4
  %v88.i.epil = zext i32 %v77.reass.i.epil to i64
  %v92.i.epil = getelementptr inbounds nuw float, ptr %v7, i64 %v88.i.epil
  %v93.i.epil = load float, ptr %v92.i.epil, align 4
  %v94.i.epil = fmul contract float %v85.i.epil, %v93.i.epil
  %v95.i.epil = fadd contract float %v3911.i.epil.init, %v94.i.epil
  br label %bb9.i

bb9.i:                                            ; preds = %bb24.i.epil.preheader, %bb9.i.loopexit.unr-lcssa, %bb20.i
  %v39.lcssa.i = phi float [ 0.000000e+00, %bb20.i ], [ %v95.i.1, %bb9.i.loopexit.unr-lcssa ], [ %v95.i.epil, %bb24.i.epil.preheader ]
  %v99.i = load i32, ptr %v98.i, align 4
  %v100.i = mul i32 %v99.i, %v3115.i
  %v102.i = load i32, ptr %v101.i, align 4
  %v103.i = mul i32 %v102.i, %v146.i
  %v104.i = add i32 %v103.i, %v100.i
  %v106.i = load i32, ptr %v105.i, align 4
  %v107.i = mul i32 %v106.i, %v142.i
  %v108.i = add i32 %v104.i, %v107.i
  %v110.i = load i32, ptr %v109.i, align 4
  %v111.i = mul i32 %v110.i, %v138.i
  %v112.i = add i32 %v108.i, %v111.i
  %v115.i = zext i32 %v112.i to i64
  %v117.i = getelementptr inbounds nuw float, ptr %v3, i64 %v115.i
  store float %v39.lcssa.i, ptr %v117.i, align 4
  %v32.not.i = icmp ult i32 %v16116.i, %v30.i
  %v153.i = zext i1 %v32.not.i to i32
  %v161.i = add nuw i32 %v16116.i, %v153.i
  br i1 %v32.not.i, label %bb20.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit

bb11.i:                                           ; preds = %bb13
  %v97 = urem i32 %v94, %v79
  %v118.i = extractvalue { i32, i1 } %v24.i, 0
  %v119.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v97, i32 %v121) #9
  %v120.i = extractvalue { i32, i1 } %v119.i, 1
  br i1 %v120.i, label %bb26.i, label %bb12.i

bb12.i:                                           ; preds = %bb11.i
  %v122.i = extractvalue { i32, i1 } %v119.i, 0
  %v123.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v101, i32 %v122) #9
  %v124.i = extractvalue { i32, i1 } %v123.i, 1
  br i1 %v124.i, label %bb27.i, label %bb13.i

bb13.i:                                           ; preds = %bb12.i
  %v126.i = extractvalue { i32, i1 } %v123.i, 0
  %v135.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v118.i, i32 %v31) #9
  %v136.i = extractvalue { i32, i1 } %v135.i, 1
  br i1 %v136.i, label %bb28.i, label %bb14.i

bb14.i:                                           ; preds = %bb13.i
  %v138.i = extractvalue { i32, i1 } %v135.i, 0
  %v139.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v122.i, i32 %v115) #9
  %v140.i = extractvalue { i32, i1 } %v139.i, 1
  br i1 %v140.i, label %bb29.i, label %bb15.i

bb15.i:                                           ; preds = %bb14.i
  %v142.i = extractvalue { i32, i1 } %v139.i, 0
  %v143.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v126.i, i32 %v116) #9
  %v144.i = extractvalue { i32, i1 } %v143.i, 1
  br i1 %v144.i, label %bb30.i, label %bb16.i

bb16.i:                                           ; preds = %bb15.i
  %v146.i = extractvalue { i32, i1 } %v143.i, 0
  %v150.i = load i32, ptr %v149.i, align 4
  %v151.not.i = icmp ult i32 %v138.i, %v150.i
  br i1 %v151.not.i, label %bb2.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit

bb20.i:                                           ; preds = %bb2.i, %bb9.i
  %v16116.i = phi i32 [ %v161.i, %bb9.i ], [ 1, %bb2.i ]
  %v3115.i = phi i32 [ %v16116.i, %bb9.i ], [ 0, %bb2.i ]
  %v38.i = load i32, ptr %v37.i, align 4
  %v41.not10.not.i = icmp eq i32 %v38.i, 0
  br i1 %v41.not10.not.i, label %bb9.i, label %bb24.lr.ph.i

bb24.lr.ph.i:                                     ; preds = %bb20.i
  %v47.i = load i32, ptr %v46.i, align 4
  %v48.i = mul i32 %v47.i, %v3115.i
  %v50.i = load i32, ptr %v49.i, align 4
  %v51.i = mul i32 %v50.i, %v146.i
  %v52.i = add i32 %v51.i, %v48.i
  %v54.i = load i32, ptr %v53.i, align 4
  %v55.i = mul i32 %v54.i, %v142.i
  %v56.i = add i32 %v52.i, %v55.i
  %v58.i = load i32, ptr %v57.i, align 4
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %v3115.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %v146.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v138.i
  %invariant.op.i = add i32 %v69.i, %v76.i
  %xtraiter = and i32 %v38.i, 1
  %1 = icmp eq i32 %v38.i, 1
  br i1 %1, label %bb24.i.epil.preheader, label %bb24.lr.ph.i.new

bb24.lr.ph.i.new:                                 ; preds = %bb24.lr.ph.i
  %unroll_iter = and i32 %v38.i, -2
  br label %bb24.i

bb24.i:                                           ; preds = %bb24.i, %bb24.lr.ph.i.new
  %v4012.i = phi i32 [ 0, %bb24.lr.ph.i.new ], [ %v178.i.1, %bb24.i ]
  %v3911.i = phi float [ 0.000000e+00, %bb24.lr.ph.i.new ], [ %v95.i.1, %bb24.i ]
  %niter = phi i32 [ 0, %bb24.lr.ph.i.new ], [ %niter.next.1, %bb24.i ]
  %v178.i = or disjoint i32 %v4012.i, 1
  %v59.i = mul i32 %v4012.i, %v58.i
  %v60.i = add i32 %v56.i, %v59.i
  %v72.i = mul i32 %v4012.i, %v71.i
  %v77.reass.i = add i32 %invariant.op.i, %v72.i
  %v80.i = zext i32 %v60.i to i64
  %v84.i = getelementptr inbounds nuw float, ptr %v5, i64 %v80.i
  %v85.i = load float, ptr %v84.i, align 4
  %v88.i = zext i32 %v77.reass.i to i64
  %v92.i = getelementptr inbounds nuw float, ptr %v7, i64 %v88.i
  %v93.i = load float, ptr %v92.i, align 4
  %v94.i = fmul contract float %v85.i, %v93.i
  %v95.i = fadd contract float %v3911.i, %v94.i
  %v178.i.1 = add nuw i32 %v4012.i, 2
  %v59.i.1 = mul i32 %v178.i, %v58.i
  %v60.i.1 = add i32 %v56.i, %v59.i.1
  %v72.i.1 = mul i32 %v178.i, %v71.i
  %v77.reass.i.1 = add i32 %invariant.op.i, %v72.i.1
  %v80.i.1 = zext i32 %v60.i.1 to i64
  %v84.i.1 = getelementptr inbounds nuw float, ptr %v5, i64 %v80.i.1
  %v85.i.1 = load float, ptr %v84.i.1, align 4
  %v88.i.1 = zext i32 %v77.reass.i.1 to i64
  %v92.i.1 = getelementptr inbounds nuw float, ptr %v7, i64 %v88.i.1
  %v93.i.1 = load float, ptr %v92.i.1, align 4
  %v94.i.1 = fmul contract float %v85.i.1, %v93.i.1
  %v95.i.1 = fadd contract float %v95.i, %v94.i.1
  %niter.next.1 = add i32 %niter, 2
  %niter.ncmp.1 = icmp eq i32 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %bb9.i.loopexit.unr-lcssa, label %bb24.i

bb25.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb26.i:                                           ; preds = %bb11.i
  tail call void @llvm.trap() #9
  unreachable

bb27.i:                                           ; preds = %bb12.i
  tail call void @llvm.trap() #9
  unreachable

bb28.i:                                           ; preds = %bb13.i
  tail call void @llvm.trap() #9
  unreachable

bb29.i:                                           ; preds = %bb14.i
  tail call void @llvm.trap() #9
  unreachable

bb30.i:                                           ; preds = %bb15.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit: ; preds = %bb9.i, %bb2.i, %bb16.i
  %v111 = add i32 %v862, %v84
  %v112.not = icmp ult i32 %v111, %v82
  br i1 %v112.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gemm_tiled_cuda_entry_21aa8599370d695c(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr readonly captures(none) %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6, ptr readonly captures(none) %v7, i64 %v8, ptr readonly captures(none) %v9, i64 %v10) #0 {
entry:
  %v10.i = alloca [4 x { float, float, float, float }], align 4
  %v37 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v128 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v132 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v133 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v134 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v136 = icmp ult i64 %v10, 3
  br i1 %v136, label %bb8, label %bb4

bb4:                                              ; preds = %entry
  %v48 = getelementptr inbounds nuw i8, ptr %v9, i64 8
  %v44 = getelementptr inbounds nuw i8, ptr %v9, i64 4
  %v41 = load i32, ptr %v9, align 4
  %v45 = load i32, ptr %v44, align 4
  %v49 = load i32, ptr %v48, align 4
  br label %bb8

bb8:                                              ; preds = %entry, %bb4
  %v86 = phi i32 [ %v49, %bb4 ], [ %v134, %entry ]
  %v85 = phi i32 [ %v45, %bb4 ], [ %v133, %entry ]
  %v84 = phi i32 [ %v41, %bb4 ], [ %v132, %entry ]
  %v87 = mul i32 %v84, %v85
  %v88 = mul i32 %v87, %v86
  %v89 = mul i32 %v132, %v133
  %v90 = mul i32 %v89, %v134
  %v91 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v138 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v139 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v143 = mul nuw i32 %v133, %v139
  %reass.add = add nuw i32 %v143, %v138
  %reass.mul = mul i32 %reass.add, %v132
  %v144 = add i32 %reass.mul, %v91
  %v93.not1 = icmp ult i32 %v144, %v88
  br i1 %v93.not1, label %bb15.lr.ph, label %bb24

bb15.lr.ph:                                       ; preds = %bb8
  %v95.not = icmp eq i32 %v84, 0
  %v105.not = icmp eq i32 %v87, 0
  %v361.i = shl nuw nsw i32 %v121, 4
  %v362.i = add nuw nsw i32 %v361.i, %v37
  %v367.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v371.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v375.i = getelementptr inbounds nuw i8, ptr %v1, i64 12
  %v43.fca.1.gep.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 4
  %v43.fca.2.gep.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 8
  %v43.fca.3.gep.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 16
  %v43.fca.1.gep5.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 20
  %v43.fca.2.gep7.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 24
  %v43.fca.3.gep9.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 28
  %v46.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 32
  %v43.fca.1.gep13.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 36
  %v43.fca.2.gep15.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 40
  %v43.fca.3.gep17.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 44
  %v47.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 48
  %v43.fca.1.gep21.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 52
  %v43.fca.2.gep23.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 56
  %v43.fca.3.gep25.i = getelementptr inbounds nuw i8, ptr %v10.i, i64 60
  %v5299.i = icmp samesign ugt i32 %v362.i, 1023
  %v399.i = shl nuw nsw i32 %v37, 2
  %v152.i = mul nuw nsw i32 %v121, 68
  %v165.i = add nuw nsw i32 %v152.i, 17
  %v178.i = add nuw nsw i32 %v152.i, 34
  %v191.i = add nuw nsw i32 %v152.i, 51
  %v265.i = shl nuw nsw i32 %v121, 2
  %0 = and i32 %v37, 15
  %v35.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v69.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v73.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v77.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  %v113.i = getelementptr inbounds nuw i8, ptr %v2, i64 16
  %v116.i = getelementptr inbounds nuw i8, ptr %v2, i64 20
  %v120.i = getelementptr inbounds nuw i8, ptr %v2, i64 24
  %v124.i = getelementptr inbounds nuw i8, ptr %v2, i64 28
  %v298.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v301.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v305.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v309.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  br i1 %v95.not, label %bb40, label %bb15.lr.ph.split

bb15.lr.ph.split:                                 ; preds = %bb15.lr.ph
  %v101.not = icmp eq i32 %v85, 0
  br i1 %v101.not, label %bb42, label %bb15.lr.ph.split.split

bb15.lr.ph.split.split:                           ; preds = %bb15.lr.ph.split
  br i1 %v105.not, label %bb43, label %bb15

bb15:                                             ; preds = %bb15.lr.ph.split.split, %bb21
  %v922 = phi i32 [ %v117, %bb21 ], [ %v144, %bb15.lr.ph.split.split ]
  %v922.frozen = freeze i32 %v922
  %v84.frozen = freeze i32 %v84
  %v100 = udiv i32 %v922.frozen, %v84.frozen
  %1 = mul i32 %v100, %v84.frozen
  %v97.decomposed = sub i32 %v922.frozen, %1
  %v103 = urem i32 %v100, %v85
  %v107 = udiv i32 %v922, %v87
  call void @llvm.lifetime.start.p0(ptr nonnull %v10.i)
  %v26.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v97.decomposed, i32 %v126) #9
  %v27.i = extractvalue { i32, i1 } %v26.i, 1
  br i1 %v27.i, label %bb66.i, label %bb38.i

bb1.loopexit.i:                                   ; preds = %bb36.i
  %v30.not.i = icmp ult i32 %v389191.i, %v380.i
  %v381.i = zext i1 %v30.not.i to i32
  %v389.i = add nuw i32 %v389191.i, %v381.i
  br i1 %v30.not.i, label %bb47.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_.exit

bb5.i:                                            ; preds = %bb47.i
  %v39.i = urem i32 %v107, %v36.i
  br i1 %v49.not152.not.i, label %bb25.i, label %bb8.preheader.i

bb8.preheader.i:                                  ; preds = %bb5.i, %bb24.i
  %v48169.i = phi i32 [ %v472.i, %bb24.i ], [ 0, %bb5.i ]
  %v43.fca.0.extract26168.i = phi float [ %.0.i.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.1.extract28167.i = phi float [ %.0.i70.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.2.extract30166.i = phi float [ %.0.i72.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.3.extract32165.i = phi float [ %.0.i74.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.0.extract234164.i = phi float [ %.0.i76.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.1.extract436163.i = phi float [ %.0.i78.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.2.extract638162.i = phi float [ %.0.i80.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.3.extract840161.i = phi float [ %.0.i82.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.0.extract1042160.i = phi float [ %.0.i84.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.1.extract1244159.i = phi float [ %.0.i86.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.2.extract1446158.i = phi float [ %.0.i88.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.3.extract1648157.i = phi float [ %.0.i90.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.0.extract1850156.i = phi float [ %.0.i92.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.1.extract2052155.i = phi float [ %.0.i94.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.2.extract2254154.i = phi float [ %.0.i96.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  %v43.fca.3.extract2456153.i = phi float [ %.0.i98.i, %bb24.i ], [ 0.000000e+00, %bb5.i ]
  br i1 %v5299.i, label %bb21.i, label %bb9.preheader.i

bb9.preheader.i:                                  ; preds = %bb8.preheader.i
  %v57.i = or disjoint i32 %v48169.i, %0
  %v60.i = icmp uge i32 %v57.i, %v376.i
  br label %bb9.i

bb9.i:                                            ; preds = %bb13.i, %bb9.preheader.i
  %v51100.i = phi i32 [ %v97.i, %bb13.i ], [ %v362.i, %bb9.preheader.i ]
  %v5458.i = lshr i32 %v51100.i, 4
  %v56.i = or disjoint i32 %v5458.i, %v363.i
  %v58.i = icmp uge i32 %v56.i, %v368.i
  %or.cond.i = select i1 %v58.i, i1 true, i1 %v60.i
  br i1 %or.cond.i, label %bb13.i, label %bb11.i

bb11.i:                                           ; preds = %bb9.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %v29190.i
  %v70.i = load i32, ptr %v69.i, align 4
  %v71.i = mul i32 %v70.i, %v39.i
  %v72.i = add i32 %v71.i, %v68.i
  %v74.i = load i32, ptr %v73.i, align 4
  %v75.i = mul i32 %v74.i, %v56.i
  %v76.i = add i32 %v72.i, %v75.i
  %v78.i = load i32, ptr %v77.i, align 4
  %v79.i = mul i32 %v78.i, %v57.i
  %v80.i = add i32 %v76.i, %v79.i
  %v81.i = zext i32 %v80.i to i64
  %v85.i = getelementptr inbounds nuw float, ptr %v5, i64 %v81.i
  %v86.i = load float, ptr %v85.i, align 4
  br label %bb13.i

bb13.i:                                           ; preds = %bb11.i, %bb9.i
  %v87.i = phi float [ %v86.i, %bb11.i ], [ 0.000000e+00, %bb9.i ]
  %v90.i = mul nuw nsw i32 %v5458.i, 17
  %v91.i = add nuw nsw i32 %v90.i, %0
  %v92.i = zext nneg i32 %v91.i to i64
  %v96.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_13 to ptr), i64 %v92.i
  store float %v87.i, ptr %v96.i, align 4
  %v97.i = add nuw nsw i32 %v51100.i, 256
  %v52.i = icmp samesign ugt i32 %v51100.i, 767
  br i1 %v52.i, label %bb16.i, label %bb9.i

bb16.i:                                           ; preds = %bb13.i, %bb20.i
  %v98102.i = phi i32 [ %v144.i, %bb20.i ], [ %v362.i, %bb13.i ]
  %v10162.i = lshr i32 %v98102.i, 6
  %v102.i = and i32 %v98102.i, 63
  %v103.i = or disjoint i32 %v10162.i, %v48169.i
  %v104.i = or disjoint i32 %v102.i, %v364.i
  %v105.i = icmp uge i32 %v103.i, %v376.i
  %v107.i = icmp uge i32 %v104.i, %v372.i
  %or.cond1.i = select i1 %v105.i, i1 true, i1 %v107.i
  br i1 %or.cond1.i, label %bb20.i, label %bb18.i

bb18.i:                                           ; preds = %bb16.i
  %v114.i = load i32, ptr %v113.i, align 4
  %v115.i = mul i32 %v114.i, %v29190.i
  %v117.i = load i32, ptr %v116.i, align 4
  %v118.i = mul i32 %v117.i, %v39.i
  %v119.i = add i32 %v118.i, %v115.i
  %v121.i = load i32, ptr %v120.i, align 4
  %v122.i = mul i32 %v121.i, %v103.i
  %v123.i = add i32 %v119.i, %v122.i
  %v125.i = load i32, ptr %v124.i, align 4
  %v126.i = mul i32 %v125.i, %v104.i
  %v127.i = add i32 %v123.i, %v126.i
  %v128.i = zext i32 %v127.i to i64
  %v132.i = getelementptr inbounds nuw float, ptr %v7, i64 %v128.i
  %v133.i = load float, ptr %v132.i, align 4
  br label %bb20.i

bb20.i:                                           ; preds = %bb18.i, %bb16.i
  %v134.i = phi float [ %v133.i, %bb18.i ], [ 0.000000e+00, %bb16.i ]
  %v137.i = mul nuw nsw i32 %v10162.i, 65
  %v138.i = add nuw nsw i32 %v137.i, %v102.i
  %v139.i = zext nneg i32 %v138.i to i64
  %v143.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_14 to ptr), i64 %v139.i
  store float %v134.i, ptr %v143.i, align 4
  %v144.i = add nuw nsw i32 %v98102.i, 256
  %v99.i = icmp samesign ugt i32 %v98102.i, 767
  br i1 %v99.i, label %bb21.i, label %bb16.i

bb21.i:                                           ; preds = %bb20.i, %bb8.preheader.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  %2 = tail call i32 @__nvvm_reflect(ptr nonnull @.str) #10
  %.not.i.i = icmp eq i32 %2, 0
  br label %bb23.i

bb23.i:                                           ; preds = %bb23.i, %bb21.i
  %v146135.i = phi i32 [ 0, %bb21.i ], [ %v471.i, %bb23.i ]
  %v43.fca.0.extract27134.i = phi float [ %v43.fca.0.extract26168.i, %bb21.i ], [ %.0.i.i, %bb23.i ]
  %v43.fca.1.extract29133.i = phi float [ %v43.fca.1.extract28167.i, %bb21.i ], [ %.0.i70.i, %bb23.i ]
  %v43.fca.2.extract31132.i = phi float [ %v43.fca.2.extract30166.i, %bb21.i ], [ %.0.i72.i, %bb23.i ]
  %v43.fca.3.extract33131.i = phi float [ %v43.fca.3.extract32165.i, %bb21.i ], [ %.0.i74.i, %bb23.i ]
  %v43.fca.0.extract235130.i = phi float [ %v43.fca.0.extract234164.i, %bb21.i ], [ %.0.i76.i, %bb23.i ]
  %v43.fca.1.extract437129.i = phi float [ %v43.fca.1.extract436163.i, %bb21.i ], [ %.0.i78.i, %bb23.i ]
  %v43.fca.2.extract639128.i = phi float [ %v43.fca.2.extract638162.i, %bb21.i ], [ %.0.i80.i, %bb23.i ]
  %v43.fca.3.extract841127.i = phi float [ %v43.fca.3.extract840161.i, %bb21.i ], [ %.0.i82.i, %bb23.i ]
  %v43.fca.0.extract1043126.i = phi float [ %v43.fca.0.extract1042160.i, %bb21.i ], [ %.0.i84.i, %bb23.i ]
  %v43.fca.1.extract1245125.i = phi float [ %v43.fca.1.extract1244159.i, %bb21.i ], [ %.0.i86.i, %bb23.i ]
  %v43.fca.2.extract1447124.i = phi float [ %v43.fca.2.extract1446158.i, %bb21.i ], [ %.0.i88.i, %bb23.i ]
  %v43.fca.3.extract1649123.i = phi float [ %v43.fca.3.extract1648157.i, %bb21.i ], [ %.0.i90.i, %bb23.i ]
  %v43.fca.0.extract1851122.i = phi float [ %v43.fca.0.extract1850156.i, %bb21.i ], [ %.0.i92.i, %bb23.i ]
  %v43.fca.1.extract2053121.i = phi float [ %v43.fca.1.extract2052155.i, %bb21.i ], [ %.0.i94.i, %bb23.i ]
  %v43.fca.2.extract2255120.i = phi float [ %v43.fca.2.extract2254154.i, %bb21.i ], [ %.0.i96.i, %bb23.i ]
  %v43.fca.3.extract2457119.i = phi float [ %v43.fca.3.extract2456153.i, %bb21.i ], [ %.0.i98.i, %bb23.i ]
  %v153.i = add nuw nsw i32 %v146135.i, %v152.i
  %v154.i = zext nneg i32 %v153.i to i64
  %v159.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_13 to ptr), i64 %v154.i
  %v160.i = load float, ptr %v159.i, align 4
  %v166.i = add nuw nsw i32 %v165.i, %v146135.i
  %v167.i = zext nneg i32 %v166.i to i64
  %v172.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_13 to ptr), i64 %v167.i
  %v173.i = load float, ptr %v172.i, align 4
  %v179.i = add nuw nsw i32 %v178.i, %v146135.i
  %v180.i = zext nneg i32 %v179.i to i64
  %v185.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_13 to ptr), i64 %v180.i
  %v186.i = load float, ptr %v185.i, align 4
  %v192.i = add nuw nsw i32 %v191.i, %v146135.i
  %v193.i = zext nneg i32 %v192.i to i64
  %v198.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_13 to ptr), i64 %v193.i
  %v199.i = load float, ptr %v198.i, align 4
  %v203.i = mul nuw nsw i32 %v146135.i, 65
  %v204.i = add nuw nsw i32 %v203.i, %v399.i
  %v205.i = zext nneg i32 %v204.i to i64
  %v210.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_14 to ptr), i64 %v205.i
  %v211.i = load float, ptr %v210.i, align 4
  %3 = zext nneg i32 %v204.i to i64
  %4 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_14 to ptr), i64 %3
  %v223.i = getelementptr inbounds nuw i8, ptr %4, i64 4
  %v224.i = load float, ptr %v223.i, align 4
  %5 = zext nneg i32 %v204.i to i64
  %6 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_14 to ptr), i64 %5
  %v236.i = getelementptr inbounds nuw i8, ptr %6, i64 8
  %v237.i = load float, ptr %v236.i, align 4
  %7 = zext nneg i32 %v204.i to i64
  %8 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_14 to ptr), i64 %7
  %v249.i = getelementptr inbounds nuw i8, ptr %8, i64 12
  %v250.i = load float, ptr %v249.i, align 4
  %9 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v211.i, float %v160.i, float %v43.fca.0.extract27134.i) #10
  %10 = tail call float @llvm.fma.f32(float %v211.i, float %v160.i, float %v43.fca.0.extract27134.i)
  %.0.i.i = select i1 %.not.i.i, float %10, float %9
  %11 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v224.i, float %v160.i, float %v43.fca.1.extract29133.i) #10
  %12 = tail call float @llvm.fma.f32(float %v224.i, float %v160.i, float %v43.fca.1.extract29133.i)
  %.0.i70.i = select i1 %.not.i.i, float %12, float %11
  %13 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v237.i, float %v160.i, float %v43.fca.2.extract31132.i) #10
  %14 = tail call float @llvm.fma.f32(float %v237.i, float %v160.i, float %v43.fca.2.extract31132.i)
  %.0.i72.i = select i1 %.not.i.i, float %14, float %13
  %15 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v250.i, float %v160.i, float %v43.fca.3.extract33131.i) #10
  %16 = tail call float @llvm.fma.f32(float %v250.i, float %v160.i, float %v43.fca.3.extract33131.i)
  %.0.i74.i = select i1 %.not.i.i, float %16, float %15
  %17 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v211.i, float %v173.i, float %v43.fca.0.extract235130.i) #10
  %18 = tail call float @llvm.fma.f32(float %v211.i, float %v173.i, float %v43.fca.0.extract235130.i)
  %.0.i76.i = select i1 %.not.i.i, float %18, float %17
  %19 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v224.i, float %v173.i, float %v43.fca.1.extract437129.i) #10
  %20 = tail call float @llvm.fma.f32(float %v224.i, float %v173.i, float %v43.fca.1.extract437129.i)
  %.0.i78.i = select i1 %.not.i.i, float %20, float %19
  %21 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v237.i, float %v173.i, float %v43.fca.2.extract639128.i) #10
  %22 = tail call float @llvm.fma.f32(float %v237.i, float %v173.i, float %v43.fca.2.extract639128.i)
  %.0.i80.i = select i1 %.not.i.i, float %22, float %21
  %23 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v250.i, float %v173.i, float %v43.fca.3.extract841127.i) #10
  %24 = tail call float @llvm.fma.f32(float %v250.i, float %v173.i, float %v43.fca.3.extract841127.i)
  %.0.i82.i = select i1 %.not.i.i, float %24, float %23
  %25 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v211.i, float %v186.i, float %v43.fca.0.extract1043126.i) #10
  %26 = tail call float @llvm.fma.f32(float %v211.i, float %v186.i, float %v43.fca.0.extract1043126.i)
  %.0.i84.i = select i1 %.not.i.i, float %26, float %25
  %27 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v224.i, float %v186.i, float %v43.fca.1.extract1245125.i) #10
  %28 = tail call float @llvm.fma.f32(float %v224.i, float %v186.i, float %v43.fca.1.extract1245125.i)
  %.0.i86.i = select i1 %.not.i.i, float %28, float %27
  %29 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v237.i, float %v186.i, float %v43.fca.2.extract1447124.i) #10
  %30 = tail call float @llvm.fma.f32(float %v237.i, float %v186.i, float %v43.fca.2.extract1447124.i)
  %.0.i88.i = select i1 %.not.i.i, float %30, float %29
  %31 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v250.i, float %v186.i, float %v43.fca.3.extract1649123.i) #10
  %32 = tail call float @llvm.fma.f32(float %v250.i, float %v186.i, float %v43.fca.3.extract1649123.i)
  %.0.i90.i = select i1 %.not.i.i, float %32, float %31
  %33 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v211.i, float %v199.i, float %v43.fca.0.extract1851122.i) #10
  %34 = tail call float @llvm.fma.f32(float %v211.i, float %v199.i, float %v43.fca.0.extract1851122.i)
  %.0.i92.i = select i1 %.not.i.i, float %34, float %33
  %35 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v224.i, float %v199.i, float %v43.fca.1.extract2053121.i) #10
  %36 = tail call float @llvm.fma.f32(float %v224.i, float %v199.i, float %v43.fca.1.extract2053121.i)
  %.0.i94.i = select i1 %.not.i.i, float %36, float %35
  %37 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v237.i, float %v199.i, float %v43.fca.2.extract2255120.i) #10
  %38 = tail call float @llvm.fma.f32(float %v237.i, float %v199.i, float %v43.fca.2.extract2255120.i)
  %.0.i96.i = select i1 %.not.i.i, float %38, float %37
  %39 = tail call float @llvm.nvvm.fma.rn.ftz.f(float %v250.i, float %v199.i, float %v43.fca.3.extract2457119.i) #10
  %40 = tail call float @llvm.fma.f32(float %v250.i, float %v199.i, float %v43.fca.3.extract2457119.i)
  %.0.i98.i = select i1 %.not.i.i, float %40, float %39
  %v471.i = add nuw nsw i32 %v146135.i, 1
  %exitcond.i = icmp eq i32 %v471.i, 16
  br i1 %exitcond.i, label %bb24.i, label %bb23.i

bb24.i:                                           ; preds = %bb23.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  %v472.i = add i32 %v48169.i, 16
  %v49.not.i = icmp ult i32 %v472.i, %v376.i
  br i1 %v49.not.i, label %bb8.preheader.i, label %bb25.i

bb25.i:                                           ; preds = %bb24.i, %bb5.i
  %.0.i98118.lcssa151.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i98.i, %bb24.i ]
  %.0.i96117.lcssa150.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i96.i, %bb24.i ]
  %.0.i94116.lcssa149.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i94.i, %bb24.i ]
  %.0.i92115.lcssa148.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i92.i, %bb24.i ]
  %.0.i90114.lcssa147.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i90.i, %bb24.i ]
  %.0.i88113.lcssa146.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i88.i, %bb24.i ]
  %.0.i86112.lcssa145.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i86.i, %bb24.i ]
  %.0.i84111.lcssa144.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i84.i, %bb24.i ]
  %.0.i82110.lcssa143.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i82.i, %bb24.i ]
  %.0.i80109.lcssa142.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i80.i, %bb24.i ]
  %.0.i78108.lcssa141.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i78.i, %bb24.i ]
  %.0.i76107.lcssa140.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i76.i, %bb24.i ]
  %.0.i74106.lcssa139.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i74.i, %bb24.i ]
  %.0.i72105.lcssa138.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i72.i, %bb24.i ]
  %.0.i70104.lcssa137.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i70.i, %bb24.i ]
  %.0.i103.lcssa136.lcssa.i = phi float [ 0.000000e+00, %bb5.i ], [ %.0.i.i, %bb24.i ]
  store float %.0.i103.lcssa136.lcssa.i, ptr %v10.i, align 4
  store float %.0.i70104.lcssa137.lcssa.i, ptr %v43.fca.1.gep.i, align 4
  store float %.0.i72105.lcssa138.lcssa.i, ptr %v43.fca.2.gep.i, align 4
  store float %.0.i74106.lcssa139.lcssa.i, ptr %v43.fca.3.gep.i, align 4
  store float %.0.i76107.lcssa140.lcssa.i, ptr %v45.i, align 4
  store float %.0.i78108.lcssa141.lcssa.i, ptr %v43.fca.1.gep5.i, align 4
  store float %.0.i80109.lcssa142.lcssa.i, ptr %v43.fca.2.gep7.i, align 4
  store float %.0.i82110.lcssa143.lcssa.i, ptr %v43.fca.3.gep9.i, align 4
  store float %.0.i84111.lcssa144.lcssa.i, ptr %v46.i, align 4
  store float %.0.i86112.lcssa145.lcssa.i, ptr %v43.fca.1.gep13.i, align 4
  store float %.0.i88113.lcssa146.lcssa.i, ptr %v43.fca.2.gep15.i, align 4
  store float %.0.i90114.lcssa147.lcssa.i, ptr %v43.fca.3.gep17.i, align 4
  store float %.0.i92115.lcssa148.lcssa.i, ptr %v47.i, align 4
  store float %.0.i94116.lcssa149.lcssa.i, ptr %v43.fca.1.gep21.i, align 4
  store float %.0.i96117.lcssa150.lcssa.i, ptr %v43.fca.2.gep23.i, align 4
  store float %.0.i98118.lcssa151.lcssa.i, ptr %v43.fca.3.gep25.i, align 4
  br label %bb27.i

bb27.i:                                           ; preds = %bb36.i, %bb25.i
  %v269186.i = phi i32 [ 0, %bb25.i ], [ %v323.i, %bb36.i ]
  %v272.i = add nuw nsw i32 %v266.i, %v269186.i
  %v273.not.i = icmp ult i32 %v272.i, %v368.i
  br i1 %v273.not.i, label %bb29.i, label %bb36.i

bb29.i:                                           ; preds = %bb27.i
  %v275.i = zext nneg i32 %v269186.i to i64
  %v277.i = getelementptr inbounds nuw { float, float, float, float }, ptr %v10.i, i64 %v275.i
  %v280.i = getelementptr inbounds nuw i8, ptr %v277.i, i64 4
  %v281.i = load float, ptr %v280.i, align 4
  %v282.i = getelementptr inbounds nuw i8, ptr %v277.i, i64 8
  %v283.i = load float, ptr %v282.i, align 4
  %v284.i = getelementptr inbounds nuw i8, ptr %v277.i, i64 12
  %v285.i = load float, ptr %v284.i, align 4
  br i1 %v294.not.i, label %bb33.i, label %bb34.i

bb33.i:                                           ; preds = %bb29.i
  %v279.i = load float, ptr %v277.i, align 4
  %v299.i = load i32, ptr %v298.i, align 4
  %v300.i = mul i32 %v299.i, %v29190.i
  %v302.i = load i32, ptr %v301.i, align 4
  %v303.i = mul i32 %v302.i, %v39.i
  %v304.i = add i32 %v303.i, %v300.i
  %v306.i = load i32, ptr %v305.i, align 4
  %v307.i = mul i32 %v306.i, %v272.i
  %v308.i = add i32 %v304.i, %v307.i
  %v310.i = load i32, ptr %v309.i, align 4
  %v311.i = mul i32 %v310.i, %v268.i
  %v312.i = add i32 %v308.i, %v311.i
  %v313.i = zext i32 %v312.i to i64
  %v321.i = getelementptr inbounds nuw float, ptr %v3, i64 %v313.i
  store float %v279.i, ptr %v321.i, align 4
  br label %bb34.i

bb34.i:                                           ; preds = %bb33.i, %bb29.i
  br i1 %v294.not.1.i, label %bb33.1.i, label %bb34.1.i

bb33.1.i:                                         ; preds = %bb34.i
  %v299.1.i = load i32, ptr %v298.i, align 4
  %v300.1.i = mul i32 %v299.1.i, %v29190.i
  %v302.1.i = load i32, ptr %v301.i, align 4
  %v303.1.i = mul i32 %v302.1.i, %v39.i
  %v304.1.i = add i32 %v303.1.i, %v300.1.i
  %v306.1.i = load i32, ptr %v305.i, align 4
  %v307.1.i = mul i32 %v306.1.i, %v272.i
  %v308.1.i = add i32 %v304.1.i, %v307.1.i
  %v310.1.i = load i32, ptr %v309.i, align 4
  %v311.1.i = mul i32 %v310.1.i, %v293.1.i
  %v312.1.i = add i32 %v308.1.i, %v311.1.i
  %v313.1.i = zext i32 %v312.1.i to i64
  %v321.1.i = getelementptr inbounds nuw float, ptr %v3, i64 %v313.1.i
  store float %v281.i, ptr %v321.1.i, align 4
  br label %bb34.1.i

bb34.1.i:                                         ; preds = %bb33.1.i, %bb34.i
  br i1 %v294.not.2.i, label %bb33.2.i, label %bb34.2.i

bb33.2.i:                                         ; preds = %bb34.1.i
  %v299.2.i = load i32, ptr %v298.i, align 4
  %v300.2.i = mul i32 %v299.2.i, %v29190.i
  %v302.2.i = load i32, ptr %v301.i, align 4
  %v303.2.i = mul i32 %v302.2.i, %v39.i
  %v304.2.i = add i32 %v303.2.i, %v300.2.i
  %v306.2.i = load i32, ptr %v305.i, align 4
  %v307.2.i = mul i32 %v306.2.i, %v272.i
  %v308.2.i = add i32 %v304.2.i, %v307.2.i
  %v310.2.i = load i32, ptr %v309.i, align 4
  %v311.2.i = mul i32 %v310.2.i, %v293.2.i
  %v312.2.i = add i32 %v308.2.i, %v311.2.i
  %v313.2.i = zext i32 %v312.2.i to i64
  %v321.2.i = getelementptr inbounds nuw float, ptr %v3, i64 %v313.2.i
  store float %v283.i, ptr %v321.2.i, align 4
  br label %bb34.2.i

bb34.2.i:                                         ; preds = %bb33.2.i, %bb34.1.i
  br i1 %v294.not.3.i, label %bb33.3.i, label %bb36.i

bb33.3.i:                                         ; preds = %bb34.2.i
  %v299.3.i = load i32, ptr %v298.i, align 4
  %v300.3.i = mul i32 %v299.3.i, %v29190.i
  %v302.3.i = load i32, ptr %v301.i, align 4
  %v303.3.i = mul i32 %v302.3.i, %v39.i
  %v304.3.i = add i32 %v303.3.i, %v300.3.i
  %v306.3.i = load i32, ptr %v305.i, align 4
  %v307.3.i = mul i32 %v306.3.i, %v272.i
  %v308.3.i = add i32 %v304.3.i, %v307.3.i
  %v310.3.i = load i32, ptr %v309.i, align 4
  %v311.3.i = mul i32 %v310.3.i, %v293.3.i
  %v312.3.i = add i32 %v308.3.i, %v311.3.i
  %v313.3.i = zext i32 %v312.3.i to i64
  %v321.3.i = getelementptr inbounds nuw float, ptr %v3, i64 %v313.3.i
  store float %v285.i, ptr %v321.3.i, align 4
  br label %bb36.i

bb36.i:                                           ; preds = %bb33.3.i, %bb34.2.i, %bb27.i
  %v323.i = add nuw nsw i32 %v269186.i, 1
  %exitcond208.i = icmp eq i32 %v323.i, 4
  br i1 %exitcond208.i, label %bb1.loopexit.i, label %bb27.i

bb38.i:                                           ; preds = %bb15
  %v324.i = extractvalue { i32, i1 } %v26.i, 0
  %v325.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v103, i32 %v127) #9
  %v326.i = extractvalue { i32, i1 } %v325.i, 1
  br i1 %v326.i, label %bb70.i, label %bb39.i

bb39.i:                                           ; preds = %bb38.i
  %v328.i = extractvalue { i32, i1 } %v325.i, 0
  %v329.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v107, i32 %v128) #9
  %v330.i = extractvalue { i32, i1 } %v329.i, 1
  br i1 %v330.i, label %bb71.i, label %bb40.i

bb40.i:                                           ; preds = %bb39.i
  %v332.i = extractvalue { i32, i1 } %v329.i, 0
  %v341.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v324.i, i32 %v37) #9
  %v342.i = extractvalue { i32, i1 } %v341.i, 1
  br i1 %v342.i, label %bb72.i, label %bb41.i

bb41.i:                                           ; preds = %bb40.i
  %v345.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v328.i, i32 %v121) #9
  %v346.i = extractvalue { i32, i1 } %v345.i, 1
  br i1 %v346.i, label %bb73.i, label %bb42.i

bb42.i:                                           ; preds = %bb41.i
  %v349.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v332.i, i32 %v122) #9
  %v350.i = extractvalue { i32, i1 } %v349.i, 1
  br i1 %v350.i, label %bb74.i, label %bb43.i

bb43.i:                                           ; preds = %bb42.i
  %v363.i = shl i32 %v103, 6
  %v364.i = shl i32 %v97.decomposed, 6
  %v368.i = load i32, ptr %v367.i, align 4
  %v372.i = load i32, ptr %v371.i, align 4
  %v376.i = load i32, ptr %v375.i, align 4
  %v380.i = load i32, ptr %v0, align 4
  %v30.not188.not.i = icmp eq i32 %v380.i, 0
  br i1 %v30.not188.not.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_.exit, label %bb47.lr.ph.i

bb47.lr.ph.i:                                     ; preds = %bb43.i
  %v49.not152.not.i = icmp eq i32 %v376.i, 0
  %v266.i = add i32 %v363.i, %v265.i
  %v268.i = add i32 %v364.i, %v399.i
  %v294.not.i = icmp ult i32 %v268.i, %v372.i
  %v293.1.i = or disjoint i32 %v268.i, 1
  %v294.not.1.i = icmp ult i32 %v293.1.i, %v372.i
  %v293.2.i = or disjoint i32 %v268.i, 2
  %v294.not.2.i = icmp ult i32 %v293.2.i, %v372.i
  %v293.3.i = or disjoint i32 %v268.i, 3
  %v294.not.3.i = icmp ult i32 %v293.3.i, %v372.i
  br label %bb47.i

bb47.i:                                           ; preds = %bb47.lr.ph.i, %bb1.loopexit.i
  %v389191.i = phi i32 [ 1, %bb47.lr.ph.i ], [ %v389.i, %bb1.loopexit.i ]
  %v29190.i = phi i32 [ 0, %bb47.lr.ph.i ], [ %v389191.i, %bb1.loopexit.i ]
  %v36.i = load i32, ptr %v35.i, align 4
  %v37.not.i = icmp eq i32 %v36.i, 0
  br i1 %v37.not.i, label %bb67.i, label %bb5.i

bb66.i:                                           ; preds = %bb15
  tail call void @llvm.trap() #9
  unreachable

bb67.i:                                           ; preds = %bb47.i
  tail call void @llvm.trap() #9
  unreachable

bb70.i:                                           ; preds = %bb38.i
  tail call void @llvm.trap() #9
  unreachable

bb71.i:                                           ; preds = %bb39.i
  tail call void @llvm.trap() #9
  unreachable

bb72.i:                                           ; preds = %bb40.i
  tail call void @llvm.trap() #9
  unreachable

bb73.i:                                           ; preds = %bb41.i
  tail call void @llvm.trap() #9
  unreachable

bb74.i:                                           ; preds = %bb42.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_.exit: ; preds = %bb1.loopexit.i, %bb43.i
  call void @llvm.lifetime.end.p0(ptr nonnull %v10.i)
  %v117 = add i32 %v922, %v90
  %v118.not = icmp ult i32 %v117, %v88
  br i1 %v118.not, label %bb21, label %bb24

bb21:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb15

bb24:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_.exit, %bb8
  ret void

bb40:                                             ; preds = %bb15.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb15.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb43:                                             ; preds = %bb15.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_add_cuda_entry_2a8e78d1ecd9fc94(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v125.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v128.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v131.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v92.i = extractvalue { i32, i1 } %v25.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v24) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v112.i = extractvalue { i32, i1 } %v109.i, 0
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v108) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v109) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v124.i = load i32, ptr %v0, align 4
  %v126.i = load i32, ptr %v125.i, align 4
  %v127.i = mul i32 %v126.i, %v124.i
  %v129.i = load i32, ptr %v128.i, align 4
  %v130.i = mul i32 %v127.i, %v129.i
  %v132.i = load i32, ptr %v131.i, align 4
  %v133.i = mul i32 %v130.i, %v132.i
  %v29.not.not7.i = icmp ult i32 %v112.i, %v133.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v137.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v112.i, %bb11.i ]
  %v137.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v125.i, align 4
  %v7.i.i = load i32, ptr %v128.i, align 4
  %v10.i.i = load i32, ptr %v131.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v60.i = zext i32 %v59.i to i64
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %spec.select2.i.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %spec.select.i.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v72.i = mul i32 %v71.i, %spec.select1.i.i
  %v73.i = add i32 %v69.i, %v72.i
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v74.i.i
  %v77.i = add i32 %v73.i, %v76.i
  %v78.i = zext i32 %v77.i to i64
  %v84.i = getelementptr inbounds nuw float, ptr %v4, i64 %v78.i
  %v85.i = load float, ptr %v84.i, align 4
  %v89.i = getelementptr inbounds nuw float, ptr %v2, i64 %v60.i
  %v90.i = load float, ptr %v89.i, align 4
  %v91.i = fadd contract float %v85.i, %v90.i
  store float %v91.i, ptr %v89.i, align 4
  %v29.not.not.i = icmp ult i32 %v137.i, %v133.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_copy_cuda_entry_ffa93d26528da195(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr writeonly captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v123.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v126.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v129.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v90.i = extractvalue { i32, i1 } %v25.i, 0
  %v91.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v92.i = extractvalue { i32, i1 } %v91.i, 1
  br i1 %v92.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v94.i = extractvalue { i32, i1 } %v91.i, 0
  %v95.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v96.i = extractvalue { i32, i1 } %v95.i, 1
  br i1 %v96.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v98.i = extractvalue { i32, i1 } %v95.i, 0
  %v107.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v90.i, i32 %v24) #9
  %v108.i = extractvalue { i32, i1 } %v107.i, 1
  br i1 %v108.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v110.i = extractvalue { i32, i1 } %v107.i, 0
  %v111.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v94.i, i32 %v108) #9
  %v112.i = extractvalue { i32, i1 } %v111.i, 1
  br i1 %v112.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v115.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v98.i, i32 %v109) #9
  %v116.i = extractvalue { i32, i1 } %v115.i, 1
  br i1 %v116.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v122.i = load i32, ptr %v0, align 4
  %v124.i = load i32, ptr %v123.i, align 4
  %v125.i = mul i32 %v124.i, %v122.i
  %v127.i = load i32, ptr %v126.i, align 4
  %v128.i = mul i32 %v125.i, %v127.i
  %v130.i = load i32, ptr %v129.i, align 4
  %v131.i = mul i32 %v128.i, %v130.i
  %v29.not.not7.i = icmp ult i32 %v110.i, %v131.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v135.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v110.i, %bb11.i ]
  %v135.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v123.i, align 4
  %v7.i.i = load i32, ptr %v126.i, align 4
  %v10.i.i = load i32, ptr %v129.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v60.i = zext i32 %v59.i to i64
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %spec.select2.i.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %spec.select.i.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v72.i = mul i32 %v71.i, %spec.select1.i.i
  %v73.i = add i32 %v69.i, %v72.i
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v74.i.i
  %v77.i = add i32 %v73.i, %v76.i
  %v78.i = zext i32 %v77.i to i64
  %v86.i = getelementptr inbounds nuw float, ptr %v4, i64 %v78.i
  %v87.i = load float, ptr %v86.i, align 4
  %v89.i = getelementptr inbounds nuw float, ptr %v2, i64 %v60.i
  store float %v87.i, ptr %v89.i, align 4
  %v29.not.not.i = icmp ult i32 %v135.i, %v131.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a90(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr readonly captures(none) %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6, ptr readonly captures(none) %v7, i64 %v8) #0 {
entry:
  %v26 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v110 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v111 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v125 = icmp ult i64 %v8, 3
  br i1 %v125, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v37 = getelementptr inbounds nuw i8, ptr %v7, i64 8
  %v33 = getelementptr inbounds nuw i8, ptr %v7, i64 4
  %v30 = load i32, ptr %v7, align 4
  %v34 = load i32, ptr %v33, align 4
  %v38 = load i32, ptr %v37, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v75 = phi i32 [ %v38, %bb2 ], [ %v123, %entry ]
  %v74 = phi i32 [ %v34, %bb2 ], [ %v122, %entry ]
  %v73 = phi i32 [ %v30, %bb2 ], [ %v121, %entry ]
  %v76 = mul i32 %v73, %v74
  %v77 = mul i32 %v76, %v75
  %v78 = mul i32 %v121, %v122
  %v79 = mul i32 %v78, %v123
  %v80 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v128 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v132 = mul nuw i32 %v122, %v128
  %reass.add = add nuw i32 %v132, %v127
  %reass.mul = mul i32 %reass.add, %v121
  %v133 = add i32 %reass.mul, %v80
  %v82.not1 = icmp ult i32 %v133, %v77
  br i1 %v82.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v84.not = icmp eq i32 %v73, 0
  %v94.not = icmp eq i32 %v76, 0
  %v133.i = getelementptr inbounds nuw i8, ptr %v1, i64 4
  %v136.i = getelementptr inbounds nuw i8, ptr %v1, i64 8
  %v139.i = getelementptr inbounds nuw i8, ptr %v1, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  %v62.i = getelementptr inbounds nuw i8, ptr %v2, i64 16
  %v65.i = getelementptr inbounds nuw i8, ptr %v2, i64 20
  %v69.i = getelementptr inbounds nuw i8, ptr %v2, i64 24
  %v73.i = getelementptr inbounds nuw i8, ptr %v2, i64 28
  %v89.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  br i1 %v84.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v90.not = icmp eq i32 %v74, 0
  br i1 %v90.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v94.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v812 = phi i32 [ %v106, %bb19 ], [ %v133, %bb13.lr.ph.split.split ]
  %v812.frozen = freeze i32 %v812
  %v73.frozen = freeze i32 %v73
  %v89 = udiv i32 %v812.frozen, %v73.frozen
  %0 = mul i32 %v89, %v73.frozen
  %v86.decomposed = sub i32 %v812.frozen, %0
  %v96 = udiv i32 %v812, %v76
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v86.decomposed, i32 %v115) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v92 = urem i32 %v89, %v74
  %v100.i = extractvalue { i32, i1 } %v25.i, 0
  %v101.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v92, i32 %v116) #9
  %v102.i = extractvalue { i32, i1 } %v101.i, 1
  br i1 %v102.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v104.i = extractvalue { i32, i1 } %v101.i, 0
  %v105.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v96, i32 %v117) #9
  %v106.i = extractvalue { i32, i1 } %v105.i, 1
  br i1 %v106.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v108.i = extractvalue { i32, i1 } %v105.i, 0
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v26) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v120.i = extractvalue { i32, i1 } %v117.i, 0
  %v121.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v104.i, i32 %v110) #9
  %v122.i = extractvalue { i32, i1 } %v121.i, 1
  br i1 %v122.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v125.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v108.i, i32 %v111) #9
  %v126.i = extractvalue { i32, i1 } %v125.i, 1
  br i1 %v126.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v132.i = load i32, ptr %v1, align 4
  %v134.i = load i32, ptr %v133.i, align 4
  %v135.i = mul i32 %v134.i, %v132.i
  %v137.i = load i32, ptr %v136.i, align 4
  %v138.i = mul i32 %v135.i, %v137.i
  %v140.i = load i32, ptr %v139.i, align 4
  %v141.i = mul i32 %v138.i, %v140.i
  %v29.not.not7.i = icmp ult i32 %v120.i, %v141.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v145.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v120.i, %bb11.i ]
  %v145.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v133.i, align 4
  %v7.i.i = load i32, ptr %v136.i, align 4
  %v10.i.i = load i32, ptr %v139.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v63.i = load i32, ptr %v62.i, align 4
  %v64.i = mul i32 %v63.i, %spec.select2.i.i
  %v66.i = load i32, ptr %v65.i, align 4
  %v67.i = mul i32 %v66.i, %spec.select.i.i
  %v68.i = add i32 %v67.i, %v64.i
  %v70.i = load i32, ptr %v69.i, align 4
  %v71.i = mul i32 %v70.i, %spec.select1.i.i
  %v72.i = add i32 %v68.i, %v71.i
  %v74.i = load i32, ptr %v73.i, align 4
  %v75.i = mul i32 %v74.i, %v74.i.i
  %v76.i = add i32 %v72.i, %v75.i
  %v82.i = load i32, ptr %v0, align 4
  %v83.i = add i32 %v59.i, %v82.i
  %v84.i = zext i32 %v83.i to i64
  %v90.i = load i32, ptr %v89.i, align 4
  %v91.i = add i32 %v76.i, %v90.i
  %v92.i = zext i32 %v91.i to i64
  %v96.i = getelementptr inbounds nuw float, ptr %v5, i64 %v92.i
  %v97.i = load float, ptr %v96.i, align 4
  %v99.i = getelementptr inbounds nuw float, ptr %v3, i64 %v84.i
  store float %v97.i, ptr %v99.i, align 4
  %v29.not.not.i = icmp ult i32 %v145.i, %v141.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v106 = add i32 %v812, %v79
  %v107.not = icmp ult i32 %v106, %v77
  br i1 %v107.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_div_cuda_entry_865343e0959a920e(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v125.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v128.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v131.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v92.i = extractvalue { i32, i1 } %v25.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v24) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v112.i = extractvalue { i32, i1 } %v109.i, 0
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v108) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v109) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v124.i = load i32, ptr %v0, align 4
  %v126.i = load i32, ptr %v125.i, align 4
  %v127.i = mul i32 %v126.i, %v124.i
  %v129.i = load i32, ptr %v128.i, align 4
  %v130.i = mul i32 %v127.i, %v129.i
  %v132.i = load i32, ptr %v131.i, align 4
  %v133.i = mul i32 %v130.i, %v132.i
  %v29.not.not7.i = icmp ult i32 %v112.i, %v133.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v137.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v112.i, %bb11.i ]
  %v137.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v125.i, align 4
  %v7.i.i = load i32, ptr %v128.i, align 4
  %v10.i.i = load i32, ptr %v131.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v60.i = zext i32 %v59.i to i64
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %spec.select2.i.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %spec.select.i.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v72.i = mul i32 %v71.i, %spec.select1.i.i
  %v73.i = add i32 %v69.i, %v72.i
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v74.i.i
  %v77.i = add i32 %v73.i, %v76.i
  %v78.i = zext i32 %v77.i to i64
  %v84.i = getelementptr inbounds nuw float, ptr %v4, i64 %v78.i
  %v85.i = load float, ptr %v84.i, align 4
  %v89.i = getelementptr inbounds nuw float, ptr %v2, i64 %v60.i
  %v90.i = load float, ptr %v89.i, align 4
  %v91.i = fdiv contract float %v90.i, %v85.i
  store float %v91.i, ptr %v89.i, align 4
  %v29.not.not.i = icmp ult i32 %v137.i, %v133.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_mul_cuda_entry_239868a540f343ef(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v125.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v128.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v131.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v92.i = extractvalue { i32, i1 } %v25.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v24) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v112.i = extractvalue { i32, i1 } %v109.i, 0
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v108) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v109) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v124.i = load i32, ptr %v0, align 4
  %v126.i = load i32, ptr %v125.i, align 4
  %v127.i = mul i32 %v126.i, %v124.i
  %v129.i = load i32, ptr %v128.i, align 4
  %v130.i = mul i32 %v127.i, %v129.i
  %v132.i = load i32, ptr %v131.i, align 4
  %v133.i = mul i32 %v130.i, %v132.i
  %v29.not.not7.i = icmp ult i32 %v112.i, %v133.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v137.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v112.i, %bb11.i ]
  %v137.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v125.i, align 4
  %v7.i.i = load i32, ptr %v128.i, align 4
  %v10.i.i = load i32, ptr %v131.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v60.i = zext i32 %v59.i to i64
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %spec.select2.i.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %spec.select.i.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v72.i = mul i32 %v71.i, %spec.select1.i.i
  %v73.i = add i32 %v69.i, %v72.i
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v74.i.i
  %v77.i = add i32 %v73.i, %v76.i
  %v78.i = zext i32 %v77.i to i64
  %v84.i = getelementptr inbounds nuw float, ptr %v4, i64 %v78.i
  %v85.i = load float, ptr %v84.i, align 4
  %v89.i = getelementptr inbounds nuw float, ptr %v2, i64 %v60.i
  %v90.i = load float, ptr %v89.i, align 4
  %v91.i = fmul contract float %v85.i, %v90.i
  store float %v91.i, ptr %v89.i, align 4
  %v29.not.not.i = icmp ult i32 %v137.i, %v133.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @gpu_sub_cuda_entry_e94075e99138db0f(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v125.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v128.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v131.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v48.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v52.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v56.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v63.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v70.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v74.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v26.i = extractvalue { i32, i1 } %v25.i, 1
  br i1 %v26.i, label %bb16.i, label %bb6.i

bb6.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v92.i = extractvalue { i32, i1 } %v25.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb17.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb18.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v24) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb19.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v112.i = extractvalue { i32, i1 } %v109.i, 0
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v108) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb20.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v109) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb21.i, label %bb11.i

bb11.i:                                           ; preds = %bb10.i
  %v124.i = load i32, ptr %v0, align 4
  %v126.i = load i32, ptr %v125.i, align 4
  %v127.i = mul i32 %v126.i, %v124.i
  %v129.i = load i32, ptr %v128.i, align 4
  %v130.i = mul i32 %v127.i, %v129.i
  %v132.i = load i32, ptr %v131.i, align 4
  %v133.i = mul i32 %v130.i, %v132.i
  %v29.not.not7.i = icmp ult i32 %v112.i, %v133.i
  br i1 %v29.not.not7.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_.exit

bb15.i:                                           ; preds = %bb11.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v288.i = phi i32 [ %v137.i, %vortx_shaders__linalg__shape__Shape__decompose.exit.i ], [ %v112.i, %bb11.i ]
  %v137.i = add i32 %v288.i, 16776960
  %v5.i.i = load i32, ptr %v125.i, align 4
  %v7.i.i = load i32, ptr %v128.i, align 4
  %v10.i.i = load i32, ptr %v131.i, align 4
  %v8.i.i = mul i32 %v10.i.i, %v7.i.i
  %v11.i.i = mul i32 %v8.i.i, %v5.i.i
  %v12.not.i.i = icmp eq i32 %v11.i.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb15.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb15.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v11.i.i
  %v31.i.i = sub i32 %v288.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v8.i.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb15.i
  %v24.i.i = udiv i32 %v288.i, %v11.i.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v8.i.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v10.i.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v8.i.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v10.i.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v10.i.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select2.i.i
  %v49.i = load i32, ptr %v48.i, align 4
  %v50.i = mul i32 %v49.i, %spec.select.i.i
  %v51.i = add i32 %v50.i, %v47.i
  %v53.i = load i32, ptr %v52.i, align 4
  %v54.i = mul i32 %v53.i, %spec.select1.i.i
  %v55.i = add i32 %v51.i, %v54.i
  %v57.i = load i32, ptr %v56.i, align 4
  %v58.i = mul i32 %v57.i, %v74.i.i
  %v59.i = add i32 %v55.i, %v58.i
  %v60.i = zext i32 %v59.i to i64
  %v64.i = load i32, ptr %v63.i, align 4
  %v65.i = mul i32 %v64.i, %spec.select2.i.i
  %v67.i = load i32, ptr %v66.i, align 4
  %v68.i = mul i32 %v67.i, %spec.select.i.i
  %v69.i = add i32 %v68.i, %v65.i
  %v71.i = load i32, ptr %v70.i, align 4
  %v72.i = mul i32 %v71.i, %spec.select1.i.i
  %v73.i = add i32 %v69.i, %v72.i
  %v75.i = load i32, ptr %v74.i, align 4
  %v76.i = mul i32 %v75.i, %v74.i.i
  %v77.i = add i32 %v73.i, %v76.i
  %v78.i = zext i32 %v77.i to i64
  %v84.i = getelementptr inbounds nuw float, ptr %v4, i64 %v78.i
  %v85.i = load float, ptr %v84.i, align 4
  %v89.i = getelementptr inbounds nuw float, ptr %v2, i64 %v60.i
  %v90.i = load float, ptr %v89.i, align 4
  %v91.i = fsub contract float %v90.i, %v85.i
  store float %v91.i, ptr %v89.i, align 4
  %v29.not.not.i = icmp ult i32 %v137.i, %v133.i
  br i1 %v29.not.not.i, label %bb15.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_.exit

bb16.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb18.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb19.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb20.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

bb21.i:                                           ; preds = %bb10.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_.exit: ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i, %bb11.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_.exit, %bb6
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

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_add_f32_cuda_entry_f78190141748e045(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_1 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v24, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v24, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v24, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v24, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v24, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store float 0.000000e+00, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not55.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not55.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load float, ptr %v23.i, align 4
  %v22.i.i = load float, ptr %v21.i.i, align 4
  %v4.i.i.i = fadd contract float %v14.i.i, %v22.i.i
  store float %v4.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i
  %v14.i11.i = load float, ptr %v23.i, align 4
  %v22.i12.i = load float, ptr %v21.i10.i, align 4
  %v4.i.i13.i = fadd contract float %v14.i11.i, %v22.i12.i
  store float %v4.i.i13.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i: ; preds = %bb1.i8.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i

bb1.i16.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i
  %v14.i19.i = load float, ptr %v23.i, align 4
  %v22.i20.i = load float, ptr %v21.i18.i, align 4
  %v4.i.i21.i = fadd contract float %v14.i19.i, %v22.i20.i
  store float %v4.i.i21.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i: ; preds = %bb1.i16.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i

bb1.i24.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i
  %v14.i27.i = load float, ptr %v23.i, align 4
  %v22.i28.i = load float, ptr %v21.i26.i, align 4
  %v4.i.i29.i = fadd contract float %v14.i27.i, %v22.i28.i
  store float %v4.i.i29.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i: ; preds = %bb1.i24.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i
  %v14.i35.i = load float, ptr %v23.i, align 4
  %v22.i36.i = load float, ptr %v21.i34.i, align 4
  %v4.i.i37.i = fadd contract float %v14.i35.i, %v22.i36.i
  store float %v4.i.i37.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i: ; preds = %bb1.i32.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i

bb1.i40.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i
  %v14.i43.i = load float, ptr %v23.i, align 4
  %v22.i44.i = load float, ptr %v21.i42.i, align 4
  %v4.i.i45.i = fadd contract float %v14.i43.i, %v22.i44.i
  store float %v4.i.i45.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i: ; preds = %bb1.i40.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i

bb1.i48.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i
  %v14.i51.i = load float, ptr %v23.i, align 4
  %v22.i52.i = load float, ptr %v21.i50.i, align 4
  %v4.i.i53.i = fadd contract float %v14.i51.i, %v22.i52.i
  store float %v4.i.i53.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i: ; preds = %bb1.i48.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i
  %v91.i = load float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_1 to ptr), align 4
  store float %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi float [ %v57.i, %bb17.i ], [ 0.000000e+00, %bb14 ]
  %v2956.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2956.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2956.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw float, ptr %v1, i64 %v40.i
  %v45.i = load float, ptr %v44.i, align 4
  %v57.i = fadd contract float %v45.i, %v56.i
  store float %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_add_i32_cuda_entry_bef18bb3c5d9cef1(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_11 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i19.i = icmp samesign ult i32 %v24, 16
  %v21.i23.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i31.i = icmp samesign ult i32 %v24, 8
  %v21.i35.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i43.i = icmp samesign ult i32 %v24, 4
  %v21.i47.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i55.i = icmp samesign ult i32 %v24, 2
  %v21.i59.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i67.i = icmp eq i32 %v24, 0
  %v21.i71.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 0, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not79.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not79.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v4.i.i.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i.i, i32 %v22.i.i) #9
  %v5.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 1
  br i1 %v5.i.i.i, label %bb2.i.i.i, label %_i32_as_std__ops__Add___add.exit.i.i

bb2.i.i.i:                                        ; preds = %bb1.i.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i.i:             ; preds = %bb1.i.i
  %v7.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 0
  store i32 %v7.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit.i: ; preds = %_i32_as_std__ops__Add___add.exit.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit18.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit.i
  %v14.i10.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i11.i, align 4
  %v4.i.i13.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i10.i, i32 %v22.i12.i) #9
  %v5.i.i14.i = extractvalue { i32, i1 } %v4.i.i13.i, 1
  br i1 %v5.i.i14.i, label %bb2.i.i17.i, label %_i32_as_std__ops__Add___add.exit.i15.i

bb2.i.i17.i:                                      ; preds = %bb1.i8.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i15.i:           ; preds = %bb1.i8.i
  %v7.i.i16.i = extractvalue { i32, i1 } %v4.i.i13.i, 0
  store i32 %v7.i.i16.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit18.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit18.i: ; preds = %_i32_as_std__ops__Add___add.exit.i15.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i19.i, label %bb1.i20.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit30.i

bb1.i20.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit18.i
  %v14.i22.i = load i32, ptr %v23.i, align 4
  %v22.i24.i = load i32, ptr %v21.i23.i, align 4
  %v4.i.i25.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i22.i, i32 %v22.i24.i) #9
  %v5.i.i26.i = extractvalue { i32, i1 } %v4.i.i25.i, 1
  br i1 %v5.i.i26.i, label %bb2.i.i29.i, label %_i32_as_std__ops__Add___add.exit.i27.i

bb2.i.i29.i:                                      ; preds = %bb1.i20.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i27.i:           ; preds = %bb1.i20.i
  %v7.i.i28.i = extractvalue { i32, i1 } %v4.i.i25.i, 0
  store i32 %v7.i.i28.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit30.i: ; preds = %_i32_as_std__ops__Add___add.exit.i27.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit18.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit42.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit30.i
  %v14.i34.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i35.i, align 4
  %v4.i.i37.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i34.i, i32 %v22.i36.i) #9
  %v5.i.i38.i = extractvalue { i32, i1 } %v4.i.i37.i, 1
  br i1 %v5.i.i38.i, label %bb2.i.i41.i, label %_i32_as_std__ops__Add___add.exit.i39.i

bb2.i.i41.i:                                      ; preds = %bb1.i32.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i39.i:           ; preds = %bb1.i32.i
  %v7.i.i40.i = extractvalue { i32, i1 } %v4.i.i37.i, 0
  store i32 %v7.i.i40.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit42.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit42.i: ; preds = %_i32_as_std__ops__Add___add.exit.i39.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i43.i, label %bb1.i44.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit54.i

bb1.i44.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit42.i
  %v14.i46.i = load i32, ptr %v23.i, align 4
  %v22.i48.i = load i32, ptr %v21.i47.i, align 4
  %v4.i.i49.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i46.i, i32 %v22.i48.i) #9
  %v5.i.i50.i = extractvalue { i32, i1 } %v4.i.i49.i, 1
  br i1 %v5.i.i50.i, label %bb2.i.i53.i, label %_i32_as_std__ops__Add___add.exit.i51.i

bb2.i.i53.i:                                      ; preds = %bb1.i44.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i51.i:           ; preds = %bb1.i44.i
  %v7.i.i52.i = extractvalue { i32, i1 } %v4.i.i49.i, 0
  store i32 %v7.i.i52.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit54.i: ; preds = %_i32_as_std__ops__Add___add.exit.i51.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit42.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i55.i, label %bb1.i56.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit66.i

bb1.i56.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit54.i
  %v14.i58.i = load i32, ptr %v23.i, align 4
  %v22.i60.i = load i32, ptr %v21.i59.i, align 4
  %v4.i.i61.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i58.i, i32 %v22.i60.i) #9
  %v5.i.i62.i = extractvalue { i32, i1 } %v4.i.i61.i, 1
  br i1 %v5.i.i62.i, label %bb2.i.i65.i, label %_i32_as_std__ops__Add___add.exit.i63.i

bb2.i.i65.i:                                      ; preds = %bb1.i56.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i63.i:           ; preds = %bb1.i56.i
  %v7.i.i64.i = extractvalue { i32, i1 } %v4.i.i61.i, 0
  store i32 %v7.i.i64.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit66.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit66.i: ; preds = %_i32_as_std__ops__Add___add.exit.i63.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit54.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb1.i68.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit78.i

bb1.i68.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit66.i
  %v14.i70.i = load i32, ptr %v23.i, align 4
  %v22.i72.i = load i32, ptr %v21.i71.i, align 4
  %v4.i.i73.i = tail call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v14.i70.i, i32 %v22.i72.i) #9
  %v5.i.i74.i = extractvalue { i32, i1 } %v4.i.i73.i, 1
  br i1 %v5.i.i74.i, label %bb2.i.i77.i, label %_i32_as_std__ops__Add___add.exit.i75.i

bb2.i.i77.i:                                      ; preds = %bb1.i68.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Add___add.exit.i75.i:           ; preds = %bb1.i68.i
  %v7.i.i76.i = extractvalue { i32, i1 } %v4.i.i73.i, 0
  store i32 %v7.i.i76.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit78.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit78.i: ; preds = %_i32_as_std__ops__Add___add.exit.i75.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit66.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit78.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_11 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi i32 [ %v57.i, %bb17.i ], [ 0, %bb14 ]
  %v2980.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2980.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2980.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v57.i = add i32 %v56.i, %v45.i
  store i32 %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_.exit78.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_add_u32_cuda_entry_acb034c2382b2864(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_3 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i19.i = icmp samesign ult i32 %v24, 16
  %v21.i23.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i31.i = icmp samesign ult i32 %v24, 8
  %v21.i35.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i43.i = icmp samesign ult i32 %v24, 4
  %v21.i47.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i55.i = icmp samesign ult i32 %v24, 2
  %v21.i59.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i67.i = icmp eq i32 %v24, 0
  %v21.i71.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 0, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not79.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not79.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v4.i.i.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i.i, i32 %v22.i.i) #9
  %v5.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 1
  br i1 %v5.i.i.i, label %bb2.i.i.i, label %_u32_as_std__ops__Add___add.exit.i.i

bb2.i.i.i:                                        ; preds = %bb1.i.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i.i:             ; preds = %bb1.i.i
  %v7.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 0
  store i32 %v7.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit.i: ; preds = %_u32_as_std__ops__Add___add.exit.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit18.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit.i
  %v14.i10.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i11.i, align 4
  %v4.i.i13.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i10.i, i32 %v22.i12.i) #9
  %v5.i.i14.i = extractvalue { i32, i1 } %v4.i.i13.i, 1
  br i1 %v5.i.i14.i, label %bb2.i.i17.i, label %_u32_as_std__ops__Add___add.exit.i15.i

bb2.i.i17.i:                                      ; preds = %bb1.i8.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i15.i:           ; preds = %bb1.i8.i
  %v7.i.i16.i = extractvalue { i32, i1 } %v4.i.i13.i, 0
  store i32 %v7.i.i16.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit18.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit18.i: ; preds = %_u32_as_std__ops__Add___add.exit.i15.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i19.i, label %bb1.i20.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit30.i

bb1.i20.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit18.i
  %v14.i22.i = load i32, ptr %v23.i, align 4
  %v22.i24.i = load i32, ptr %v21.i23.i, align 4
  %v4.i.i25.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i22.i, i32 %v22.i24.i) #9
  %v5.i.i26.i = extractvalue { i32, i1 } %v4.i.i25.i, 1
  br i1 %v5.i.i26.i, label %bb2.i.i29.i, label %_u32_as_std__ops__Add___add.exit.i27.i

bb2.i.i29.i:                                      ; preds = %bb1.i20.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i27.i:           ; preds = %bb1.i20.i
  %v7.i.i28.i = extractvalue { i32, i1 } %v4.i.i25.i, 0
  store i32 %v7.i.i28.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit30.i: ; preds = %_u32_as_std__ops__Add___add.exit.i27.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit18.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit42.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit30.i
  %v14.i34.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i35.i, align 4
  %v4.i.i37.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i34.i, i32 %v22.i36.i) #9
  %v5.i.i38.i = extractvalue { i32, i1 } %v4.i.i37.i, 1
  br i1 %v5.i.i38.i, label %bb2.i.i41.i, label %_u32_as_std__ops__Add___add.exit.i39.i

bb2.i.i41.i:                                      ; preds = %bb1.i32.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i39.i:           ; preds = %bb1.i32.i
  %v7.i.i40.i = extractvalue { i32, i1 } %v4.i.i37.i, 0
  store i32 %v7.i.i40.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit42.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit42.i: ; preds = %_u32_as_std__ops__Add___add.exit.i39.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i43.i, label %bb1.i44.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit54.i

bb1.i44.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit42.i
  %v14.i46.i = load i32, ptr %v23.i, align 4
  %v22.i48.i = load i32, ptr %v21.i47.i, align 4
  %v4.i.i49.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i46.i, i32 %v22.i48.i) #9
  %v5.i.i50.i = extractvalue { i32, i1 } %v4.i.i49.i, 1
  br i1 %v5.i.i50.i, label %bb2.i.i53.i, label %_u32_as_std__ops__Add___add.exit.i51.i

bb2.i.i53.i:                                      ; preds = %bb1.i44.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i51.i:           ; preds = %bb1.i44.i
  %v7.i.i52.i = extractvalue { i32, i1 } %v4.i.i49.i, 0
  store i32 %v7.i.i52.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit54.i: ; preds = %_u32_as_std__ops__Add___add.exit.i51.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit42.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i55.i, label %bb1.i56.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit66.i

bb1.i56.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit54.i
  %v14.i58.i = load i32, ptr %v23.i, align 4
  %v22.i60.i = load i32, ptr %v21.i59.i, align 4
  %v4.i.i61.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i58.i, i32 %v22.i60.i) #9
  %v5.i.i62.i = extractvalue { i32, i1 } %v4.i.i61.i, 1
  br i1 %v5.i.i62.i, label %bb2.i.i65.i, label %_u32_as_std__ops__Add___add.exit.i63.i

bb2.i.i65.i:                                      ; preds = %bb1.i56.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i63.i:           ; preds = %bb1.i56.i
  %v7.i.i64.i = extractvalue { i32, i1 } %v4.i.i61.i, 0
  store i32 %v7.i.i64.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit66.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit66.i: ; preds = %_u32_as_std__ops__Add___add.exit.i63.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit54.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb1.i68.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit78.i

bb1.i68.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit66.i
  %v14.i70.i = load i32, ptr %v23.i, align 4
  %v22.i72.i = load i32, ptr %v21.i71.i, align 4
  %v4.i.i73.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v14.i70.i, i32 %v22.i72.i) #9
  %v5.i.i74.i = extractvalue { i32, i1 } %v4.i.i73.i, 1
  br i1 %v5.i.i74.i, label %bb2.i.i77.i, label %_u32_as_std__ops__Add___add.exit.i75.i

bb2.i.i77.i:                                      ; preds = %bb1.i68.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Add___add.exit.i75.i:           ; preds = %bb1.i68.i
  %v7.i.i76.i = extractvalue { i32, i1 } %v4.i.i73.i, 0
  store i32 %v7.i.i76.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit78.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit78.i: ; preds = %_u32_as_std__ops__Add___add.exit.i75.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit66.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit78.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_3 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi i32 [ %v57.i, %bb17.i ], [ 0, %bb14 ]
  %v2980.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2980.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2980.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v57.i = add i32 %v56.i, %v45.i
  store i32 %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_.exit78.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_max_f32_cuda_entry_a05c26155a54d6e7(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_6 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i17.i = icmp samesign ult i32 %v24, 16
  %v21.i21.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i27.i = icmp samesign ult i32 %v24, 8
  %v21.i31.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i37.i = icmp samesign ult i32 %v24, 4
  %v21.i41.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i47.i = icmp samesign ult i32 %v24, 2
  %v21.i51.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i57.i = icmp eq i32 %v24, 0
  %v21.i61.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store float 0xC3ABC16D60000000, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not67.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not67.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load float, ptr %v23.i, align 4
  %v22.i.i = load float, ptr %v21.i.i, align 4
  %v23.i.i = fcmp uno float %v14.i.i, 0.000000e+00
  %v24.i.i = fcmp oge float %v22.i.i, %v14.i.i
  %0 = select i1 %v23.i.i, i1 true, i1 %v24.i.i
  %v26.i.i = select i1 %0, float %v22.i.i, float %v14.i.i
  store float %v26.i.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit16.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit.i
  %v14.i10.i = load float, ptr %v23.i, align 4
  %v22.i12.i = load float, ptr %v21.i11.i, align 4
  %v23.i13.i = fcmp uno float %v14.i10.i, 0.000000e+00
  %v24.i14.i = fcmp oge float %v22.i12.i, %v14.i10.i
  %1 = select i1 %v23.i13.i, i1 true, i1 %v24.i14.i
  %v26.i15.i = select i1 %1, float %v22.i12.i, float %v14.i10.i
  store float %v26.i15.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit16.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit16.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i17.i, label %bb1.i18.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit26.i

bb1.i18.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit16.i
  %v14.i20.i = load float, ptr %v23.i, align 4
  %v22.i22.i = load float, ptr %v21.i21.i, align 4
  %v23.i23.i = fcmp uno float %v14.i20.i, 0.000000e+00
  %v24.i24.i = fcmp oge float %v22.i22.i, %v14.i20.i
  %2 = select i1 %v23.i23.i, i1 true, i1 %v24.i24.i
  %v26.i25.i = select i1 %2, float %v22.i22.i, float %v14.i20.i
  store float %v26.i25.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit26.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit26.i: ; preds = %bb1.i18.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit16.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i27.i, label %bb1.i28.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit36.i

bb1.i28.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit26.i
  %v14.i30.i = load float, ptr %v23.i, align 4
  %v22.i32.i = load float, ptr %v21.i31.i, align 4
  %v23.i33.i = fcmp uno float %v14.i30.i, 0.000000e+00
  %v24.i34.i = fcmp oge float %v22.i32.i, %v14.i30.i
  %3 = select i1 %v23.i33.i, i1 true, i1 %v24.i34.i
  %v26.i35.i = select i1 %3, float %v22.i32.i, float %v14.i30.i
  store float %v26.i35.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit36.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit36.i: ; preds = %bb1.i28.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit26.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i37.i, label %bb1.i38.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit46.i

bb1.i38.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit36.i
  %v14.i40.i = load float, ptr %v23.i, align 4
  %v22.i42.i = load float, ptr %v21.i41.i, align 4
  %v23.i43.i = fcmp uno float %v14.i40.i, 0.000000e+00
  %v24.i44.i = fcmp oge float %v22.i42.i, %v14.i40.i
  %4 = select i1 %v23.i43.i, i1 true, i1 %v24.i44.i
  %v26.i45.i = select i1 %4, float %v22.i42.i, float %v14.i40.i
  store float %v26.i45.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit46.i: ; preds = %bb1.i38.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit36.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit56.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit46.i
  %v14.i50.i = load float, ptr %v23.i, align 4
  %v22.i52.i = load float, ptr %v21.i51.i, align 4
  %v23.i53.i = fcmp uno float %v14.i50.i, 0.000000e+00
  %v24.i54.i = fcmp oge float %v22.i52.i, %v14.i50.i
  %5 = select i1 %v23.i53.i, i1 true, i1 %v24.i54.i
  %v26.i55.i = select i1 %5, float %v22.i52.i, float %v14.i50.i
  store float %v26.i55.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit56.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit56.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i57.i, label %bb1.i58.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit66.i

bb1.i58.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit56.i
  %v14.i60.i = load float, ptr %v23.i, align 4
  %v22.i62.i = load float, ptr %v21.i61.i, align 4
  %v23.i63.i = fcmp uno float %v14.i60.i, 0.000000e+00
  %v24.i64.i = fcmp oge float %v22.i62.i, %v14.i60.i
  %6 = select i1 %v23.i63.i, i1 true, i1 %v24.i64.i
  %v26.i65.i = select i1 %6, float %v22.i62.i, float %v14.i60.i
  store float %v26.i65.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit66.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit66.i: ; preds = %bb1.i58.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit56.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i57.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_.exit

bb12.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit66.i
  %v90.i = load float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_6 to ptr), align 4
  store float %v90.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi float [ %v60.i, %bb17.i ], [ 0xC3ABC16D60000000, %bb14 ]
  %v2968.i = phi i32 [ %v96.i, %bb17.i ], [ %v24, %bb14 ]
  %v96.i = add i32 %v2968.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2968.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw float, ptr %v1, i64 %v40.i
  %v45.i = load float, ptr %v44.i, align 4
  %v57.i = fcmp uno float %v56.i, 0.000000e+00
  %v58.i = fcmp oge float %v45.i, %v56.i
  %7 = select i1 %v57.i, i1 true, i1 %v58.i
  %v60.i = select i1 %7, float %v45.i, float %v56.i
  store float %v60.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v96.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max.exit66.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_max_i32_cuda_entry_38e9e429508b9747(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_4 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v24, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v24, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v24, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v24, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v24, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 -2147483648, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not55.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not55.i, label %bb18.i, label %bb4.i

bb4.i:                                            ; preds = %bb18.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v12.i.i.i = tail call i32 @llvm.smax.i32(i32 %v22.i.i, i32 %v14.i.i)
  store i32 %v12.i.i.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit14.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit.i
  %v14.i11.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i10.i, align 4
  %v12.i.i13.i = tail call i32 @llvm.smax.i32(i32 %v22.i12.i, i32 %v14.i11.i)
  store i32 %v12.i.i13.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit14.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit14.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit22.i

bb1.i16.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit14.i
  %v14.i19.i = load i32, ptr %v23.i, align 4
  %v22.i20.i = load i32, ptr %v21.i18.i, align 4
  %v12.i.i21.i = tail call i32 @llvm.smax.i32(i32 %v22.i20.i, i32 %v14.i19.i)
  store i32 %v12.i.i21.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit22.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit22.i: ; preds = %bb1.i16.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit30.i

bb1.i24.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit22.i
  %v14.i27.i = load i32, ptr %v23.i, align 4
  %v22.i28.i = load i32, ptr %v21.i26.i, align 4
  %v12.i.i29.i = tail call i32 @llvm.smax.i32(i32 %v22.i28.i, i32 %v14.i27.i)
  store i32 %v12.i.i29.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit30.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit30.i: ; preds = %bb1.i24.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit38.i

bb1.i32.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit30.i
  %v14.i35.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i34.i, align 4
  %v12.i.i37.i = tail call i32 @llvm.smax.i32(i32 %v22.i36.i, i32 %v14.i35.i)
  store i32 %v12.i.i37.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit38.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit38.i: ; preds = %bb1.i32.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit46.i

bb1.i40.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit38.i
  %v14.i43.i = load i32, ptr %v23.i, align 4
  %v22.i44.i = load i32, ptr %v21.i42.i, align 4
  %v12.i.i45.i = tail call i32 @llvm.smax.i32(i32 %v22.i44.i, i32 %v14.i43.i)
  store i32 %v12.i.i45.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit46.i: ; preds = %bb1.i40.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit54.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit46.i
  %v14.i51.i = load i32, ptr %v23.i, align 4
  %v22.i52.i = load i32, ptr %v21.i50.i, align 4
  %v12.i.i53.i = tail call i32 @llvm.smax.i32(i32 %v22.i52.i, i32 %v14.i51.i)
  store i32 %v12.i.i53.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit54.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit54.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb13.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_.exit

bb13.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit54.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_4 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_.exit

bb18.i:                                           ; preds = %bb14, %bb18.i
  %v56.i = phi i32 [ %v12.i.i, %bb18.i ], [ -2147483648, %bb14 ]
  %v2956.i = phi i32 [ %v97.i, %bb18.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2956.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2956.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v12.i.i = tail call i32 @llvm.smax.i32(i32 %v45.i, i32 %v56.i)
  store i32 %v12.i.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb18.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max.exit54.i, %bb13.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_max_u32_cuda_entry_1f11ed5faf5641a7(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_5 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v24, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v24, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v24, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v24, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v24, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 0, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not55.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not55.i, label %bb18.i, label %bb4.i

bb4.i:                                            ; preds = %bb18.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v12.i.i.i = tail call i32 @llvm.umax.i32(i32 %v22.i.i, i32 %v14.i.i)
  store i32 %v12.i.i.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit14.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit.i
  %v14.i11.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i10.i, align 4
  %v12.i.i13.i = tail call i32 @llvm.umax.i32(i32 %v22.i12.i, i32 %v14.i11.i)
  store i32 %v12.i.i13.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit14.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit14.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit22.i

bb1.i16.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit14.i
  %v14.i19.i = load i32, ptr %v23.i, align 4
  %v22.i20.i = load i32, ptr %v21.i18.i, align 4
  %v12.i.i21.i = tail call i32 @llvm.umax.i32(i32 %v22.i20.i, i32 %v14.i19.i)
  store i32 %v12.i.i21.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit22.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit22.i: ; preds = %bb1.i16.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit30.i

bb1.i24.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit22.i
  %v14.i27.i = load i32, ptr %v23.i, align 4
  %v22.i28.i = load i32, ptr %v21.i26.i, align 4
  %v12.i.i29.i = tail call i32 @llvm.umax.i32(i32 %v22.i28.i, i32 %v14.i27.i)
  store i32 %v12.i.i29.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit30.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit30.i: ; preds = %bb1.i24.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit38.i

bb1.i32.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit30.i
  %v14.i35.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i34.i, align 4
  %v12.i.i37.i = tail call i32 @llvm.umax.i32(i32 %v22.i36.i, i32 %v14.i35.i)
  store i32 %v12.i.i37.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit38.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit38.i: ; preds = %bb1.i32.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit46.i

bb1.i40.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit38.i
  %v14.i43.i = load i32, ptr %v23.i, align 4
  %v22.i44.i = load i32, ptr %v21.i42.i, align 4
  %v12.i.i45.i = tail call i32 @llvm.umax.i32(i32 %v22.i44.i, i32 %v14.i43.i)
  store i32 %v12.i.i45.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit46.i: ; preds = %bb1.i40.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit54.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit46.i
  %v14.i51.i = load i32, ptr %v23.i, align 4
  %v22.i52.i = load i32, ptr %v21.i50.i, align 4
  %v12.i.i53.i = tail call i32 @llvm.umax.i32(i32 %v22.i52.i, i32 %v14.i51.i)
  store i32 %v12.i.i53.i, ptr %v23.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit54.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit54.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb13.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_.exit

bb13.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit54.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_5 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_.exit

bb18.i:                                           ; preds = %bb14, %bb18.i
  %v56.i = phi i32 [ %v12.i.i, %bb18.i ], [ 0, %bb14 ]
  %v2956.i = phi i32 [ %v97.i, %bb18.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2956.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2956.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v12.i.i = tail call i32 @llvm.umax.i32(i32 %v45.i, i32 %v56.i)
  store i32 %v12.i.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb18.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max.exit54.i, %bb13.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_min_f32_cuda_entry_acce11c934fa7efe(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v25 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v110 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v124 = icmp ult i64 %v6, 3
  br i1 %v124, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v36 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v32 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v29 = load i32, ptr %v5, align 4
  %v33 = load i32, ptr %v32, align 4
  %v37 = load i32, ptr %v36, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v74 = phi i32 [ %v37, %bb3 ], [ %v122, %entry ]
  %v73 = phi i32 [ %v33, %bb3 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v29, %bb3 ], [ %v120, %entry ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v131 = mul nuw i32 %v121, %v127
  %reass.add = add nuw i32 %v131, %v126
  %reass.mul = mul i32 %reass.add, %v120
  %v132 = add i32 %reass.mul, %v79
  %v81.not1 = icmp ult i32 %v132, %v76
  br i1 %v81.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v83.not = icmp eq i32 %v72, 0
  %v93.not = icmp eq i32 %v75, 0
  %v128.i = zext nneg i32 %v25 to i64
  %v134.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_8 to ptr), i64 %v128.i
  %v138.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v35.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v25, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v25, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 128
  %v6.not.i17.i = icmp samesign ult i32 %v25, 16
  %v21.i21.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 64
  %v6.not.i27.i = icmp samesign ult i32 %v25, 8
  %v21.i31.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 32
  %v6.not.i37.i = icmp samesign ult i32 %v25, 4
  %v21.i41.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 16
  %v6.not.i47.i = icmp samesign ult i32 %v25, 2
  %v21.i51.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 8
  %v6.not.i57.i = icmp eq i32 %v25, 0
  %v21.i61.i = getelementptr inbounds nuw i8, ptr %v134.i, i64 4
  br i1 %v83.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v89.not = icmp eq i32 %v73, 0
  br i1 %v89.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v93.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v802 = phi i32 [ %v105, %bb20 ], [ %v132, %bb14.lr.ph.split.split ]
  %v802.frozen = freeze i32 %v802
  %v72.frozen = freeze i32 %v72
  %v88 = udiv i32 %v802.frozen, %v72.frozen
  %0 = mul i32 %v88, %v72.frozen
  %v85.decomposed = sub i32 %v802.frozen, %0
  %v95 = udiv i32 %v802, %v75
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v85.decomposed, i32 %v114) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb26.i, label %bb14.i

bb4.i:                                            ; preds = %bb23.i, %bb19.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load float, ptr %v134.i, align 4
  %v22.i.i = load float, ptr %v21.i.i, align 4
  %v23.i.i = fcmp uno float %v14.i.i, 0.000000e+00
  %v24.i.i = fcmp ole float %v22.i.i, %v14.i.i
  %1 = select i1 %v23.i.i, i1 true, i1 %v24.i.i
  %v26.i.i = select i1 %1, float %v22.i.i, float %v14.i.i
  store float %v26.i.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit16.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit.i
  %v14.i10.i = load float, ptr %v134.i, align 4
  %v22.i12.i = load float, ptr %v21.i11.i, align 4
  %v23.i13.i = fcmp uno float %v14.i10.i, 0.000000e+00
  %v24.i14.i = fcmp ole float %v22.i12.i, %v14.i10.i
  %2 = select i1 %v23.i13.i, i1 true, i1 %v24.i14.i
  %v26.i15.i = select i1 %2, float %v22.i12.i, float %v14.i10.i
  store float %v26.i15.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit16.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit16.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i17.i, label %bb1.i18.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit26.i

bb1.i18.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit16.i
  %v14.i20.i = load float, ptr %v134.i, align 4
  %v22.i22.i = load float, ptr %v21.i21.i, align 4
  %v23.i23.i = fcmp uno float %v14.i20.i, 0.000000e+00
  %v24.i24.i = fcmp ole float %v22.i22.i, %v14.i20.i
  %3 = select i1 %v23.i23.i, i1 true, i1 %v24.i24.i
  %v26.i25.i = select i1 %3, float %v22.i22.i, float %v14.i20.i
  store float %v26.i25.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit26.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit26.i: ; preds = %bb1.i18.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit16.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i27.i, label %bb1.i28.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit36.i

bb1.i28.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit26.i
  %v14.i30.i = load float, ptr %v134.i, align 4
  %v22.i32.i = load float, ptr %v21.i31.i, align 4
  %v23.i33.i = fcmp uno float %v14.i30.i, 0.000000e+00
  %v24.i34.i = fcmp ole float %v22.i32.i, %v14.i30.i
  %4 = select i1 %v23.i33.i, i1 true, i1 %v24.i34.i
  %v26.i35.i = select i1 %4, float %v22.i32.i, float %v14.i30.i
  store float %v26.i35.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit36.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit36.i: ; preds = %bb1.i28.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit26.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i37.i, label %bb1.i38.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit46.i

bb1.i38.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit36.i
  %v14.i40.i = load float, ptr %v134.i, align 4
  %v22.i42.i = load float, ptr %v21.i41.i, align 4
  %v23.i43.i = fcmp uno float %v14.i40.i, 0.000000e+00
  %v24.i44.i = fcmp ole float %v22.i42.i, %v14.i40.i
  %5 = select i1 %v23.i43.i, i1 true, i1 %v24.i44.i
  %v26.i45.i = select i1 %5, float %v22.i42.i, float %v14.i40.i
  store float %v26.i45.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit46.i: ; preds = %bb1.i38.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit36.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit56.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit46.i
  %v14.i50.i = load float, ptr %v134.i, align 4
  %v22.i52.i = load float, ptr %v21.i51.i, align 4
  %v23.i53.i = fcmp uno float %v14.i50.i, 0.000000e+00
  %v24.i54.i = fcmp ole float %v22.i52.i, %v14.i50.i
  %6 = select i1 %v23.i53.i, i1 true, i1 %v24.i54.i
  %v26.i55.i = select i1 %6, float %v22.i52.i, float %v14.i50.i
  store float %v26.i55.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit56.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit56.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i57.i, label %bb1.i58.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit66.i

bb1.i58.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit56.i
  %v14.i60.i = load float, ptr %v134.i, align 4
  %v22.i62.i = load float, ptr %v21.i61.i, align 4
  %v23.i63.i = fcmp uno float %v14.i60.i, 0.000000e+00
  %v24.i64.i = fcmp ole float %v22.i62.i, %v14.i60.i
  %7 = select i1 %v23.i63.i, i1 true, i1 %v24.i64.i
  %v26.i65.i = select i1 %7, float %v22.i62.i, float %v14.i60.i
  store float %v26.i65.i, ptr %v134.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit66.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit66.i: ; preds = %bb1.i58.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit56.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i57.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_.exit

bb12.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit66.i
  %v88.i = load float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_8 to ptr), align 4
  store float %v88.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_.exit

bb14.i:                                           ; preds = %bb14
  %v91 = urem i32 %v88, %v73
  %v91.i = extractvalue { i32, i1 } %v24.i, 0
  %v92.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v91, i32 %v115) #9
  %v93.i = extractvalue { i32, i1 } %v92.i, 1
  br i1 %v93.i, label %bb27.i, label %bb15.i

bb15.i:                                           ; preds = %bb14.i
  %v95.i = extractvalue { i32, i1 } %v92.i, 0
  %v96.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v95, i32 %v116) #9
  %v97.i = extractvalue { i32, i1 } %v96.i, 1
  br i1 %v97.i, label %bb28.i, label %bb16.i

bb16.i:                                           ; preds = %bb15.i
  %v99.i = extractvalue { i32, i1 } %v96.i, 0
  %v108.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v91.i, i32 %v25) #9
  %v109.i = extractvalue { i32, i1 } %v108.i, 1
  br i1 %v109.i, label %bb29.i, label %bb17.i

bb17.i:                                           ; preds = %bb16.i
  %v112.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v95.i, i32 %v109) #9
  %v113.i = extractvalue { i32, i1 } %v112.i, 1
  br i1 %v113.i, label %bb30.i, label %bb18.i

bb18.i:                                           ; preds = %bb17.i
  %v116.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v99.i, i32 %v110) #9
  %v117.i = extractvalue { i32, i1 } %v116.i, 1
  br i1 %v117.i, label %bb31.i, label %bb19.i

bb19.i:                                           ; preds = %bb18.i
  store float 0x43ABC16D60000000, ptr %v134.i, align 4
  %v139.i = load i32, ptr %v138.i, align 4
  %v28.not.not67.i = icmp ult i32 %v25, %v139.i
  br i1 %v28.not.not67.i, label %bb23.i, label %bb4.i

bb23.i:                                           ; preds = %bb19.i, %bb23.i
  %v54.i = phi float [ %v58.i, %bb23.i ], [ 0x43ABC16D60000000, %bb19.i ]
  %v2768.i = phi i32 [ %v143.i, %bb23.i ], [ %v25, %bb19.i ]
  %v143.i = add i32 %v2768.i, 128
  %v36.i = load i32, ptr %v35.i, align 4
  %v37.i = mul i32 %v36.i, %v2768.i
  %v38.i = zext i32 %v37.i to i64
  %v42.i = getelementptr inbounds nuw float, ptr %v1, i64 %v38.i
  %v43.i = load float, ptr %v42.i, align 4
  %v55.i = fcmp uno float %v54.i, 0.000000e+00
  %v56.i = fcmp ole float %v43.i, %v54.i
  %8 = select i1 %v55.i, i1 true, i1 %v56.i
  %v58.i = select i1 %8, float %v43.i, float %v54.i
  store float %v58.i, ptr %v134.i, align 4
  %v28.not.not.i = icmp ult i32 %v143.i, %v139.i
  br i1 %v28.not.not.i, label %bb23.i, label %bb4.i

bb26.i:                                           ; preds = %bb14
  tail call void @llvm.trap() #9
  unreachable

bb27.i:                                           ; preds = %bb14.i
  tail call void @llvm.trap() #9
  unreachable

bb28.i:                                           ; preds = %bb15.i
  tail call void @llvm.trap() #9
  unreachable

bb29.i:                                           ; preds = %bb16.i
  tail call void @llvm.trap() #9
  unreachable

bb30.i:                                           ; preds = %bb17.i
  tail call void @llvm.trap() #9
  unreachable

bb31.i:                                           ; preds = %bb18.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min.exit66.i, %bb12.i
  %v105 = add i32 %v802, %v78
  %v106.not = icmp ult i32 %v105, %v76
  br i1 %v106.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_min_i32_cuda_entry_df8859089b3c2372(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v25 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v110 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v124 = icmp ult i64 %v6, 3
  br i1 %v124, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v36 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v32 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v29 = load i32, ptr %v5, align 4
  %v33 = load i32, ptr %v32, align 4
  %v37 = load i32, ptr %v36, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v74 = phi i32 [ %v37, %bb3 ], [ %v122, %entry ]
  %v73 = phi i32 [ %v33, %bb3 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v29, %bb3 ], [ %v120, %entry ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v131 = mul nuw i32 %v121, %v127
  %reass.add = add nuw i32 %v131, %v126
  %reass.mul = mul i32 %reass.add, %v120
  %v132 = add i32 %reass.mul, %v79
  %v81.not1 = icmp ult i32 %v132, %v76
  br i1 %v81.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v83.not = icmp eq i32 %v72, 0
  %v93.not = icmp eq i32 %v75, 0
  %v129.i = zext nneg i32 %v25 to i64
  %v135.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_12 to ptr), i64 %v129.i
  %v139.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v35.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v25, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v25, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v25, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v25, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v25, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v25, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v25, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 4
  br i1 %v83.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v89.not = icmp eq i32 %v73, 0
  br i1 %v89.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v93.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v802 = phi i32 [ %v105, %bb20 ], [ %v132, %bb14.lr.ph.split.split ]
  %v802.frozen = freeze i32 %v802
  %v72.frozen = freeze i32 %v72
  %v88 = udiv i32 %v802.frozen, %v72.frozen
  %0 = mul i32 %v88, %v72.frozen
  %v85.decomposed = sub i32 %v802.frozen, %0
  %v95 = udiv i32 %v802, %v75
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v85.decomposed, i32 %v114) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb26.i, label %bb15.i

bb4.i:                                            ; preds = %bb24.i, %bb20.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v135.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v12.i.i.i = tail call i32 @llvm.smin.i32(i32 %v22.i.i, i32 %v14.i.i)
  store i32 %v12.i.i.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit14.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit.i
  %v14.i11.i = load i32, ptr %v135.i, align 4
  %v22.i12.i = load i32, ptr %v21.i10.i, align 4
  %v12.i.i13.i = tail call i32 @llvm.smin.i32(i32 %v22.i12.i, i32 %v14.i11.i)
  store i32 %v12.i.i13.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit14.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit14.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit22.i

bb1.i16.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit14.i
  %v14.i19.i = load i32, ptr %v135.i, align 4
  %v22.i20.i = load i32, ptr %v21.i18.i, align 4
  %v12.i.i21.i = tail call i32 @llvm.smin.i32(i32 %v22.i20.i, i32 %v14.i19.i)
  store i32 %v12.i.i21.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit22.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit22.i: ; preds = %bb1.i16.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit30.i

bb1.i24.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit22.i
  %v14.i27.i = load i32, ptr %v135.i, align 4
  %v22.i28.i = load i32, ptr %v21.i26.i, align 4
  %v12.i.i29.i = tail call i32 @llvm.smin.i32(i32 %v22.i28.i, i32 %v14.i27.i)
  store i32 %v12.i.i29.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit30.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit30.i: ; preds = %bb1.i24.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit38.i

bb1.i32.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit30.i
  %v14.i35.i = load i32, ptr %v135.i, align 4
  %v22.i36.i = load i32, ptr %v21.i34.i, align 4
  %v12.i.i37.i = tail call i32 @llvm.smin.i32(i32 %v22.i36.i, i32 %v14.i35.i)
  store i32 %v12.i.i37.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit38.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit38.i: ; preds = %bb1.i32.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit46.i

bb1.i40.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit38.i
  %v14.i43.i = load i32, ptr %v135.i, align 4
  %v22.i44.i = load i32, ptr %v21.i42.i, align 4
  %v12.i.i45.i = tail call i32 @llvm.smin.i32(i32 %v22.i44.i, i32 %v14.i43.i)
  store i32 %v12.i.i45.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit46.i: ; preds = %bb1.i40.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit54.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit46.i
  %v14.i51.i = load i32, ptr %v135.i, align 4
  %v22.i52.i = load i32, ptr %v21.i50.i, align 4
  %v12.i.i53.i = tail call i32 @llvm.smin.i32(i32 %v22.i52.i, i32 %v14.i51.i)
  store i32 %v12.i.i53.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit54.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit54.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb13.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_.exit

bb13.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit54.i
  %v89.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_12 to ptr), align 4
  store i32 %v89.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_.exit

bb15.i:                                           ; preds = %bb14
  %v91 = urem i32 %v88, %v73
  %v92.i = extractvalue { i32, i1 } %v24.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v91, i32 %v115) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb27.i, label %bb16.i

bb16.i:                                           ; preds = %bb15.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v95, i32 %v116) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb28.i, label %bb17.i

bb17.i:                                           ; preds = %bb16.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v25) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb29.i, label %bb18.i

bb18.i:                                           ; preds = %bb17.i
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v109) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb30.i, label %bb19.i

bb19.i:                                           ; preds = %bb18.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v110) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb31.i, label %bb20.i

bb20.i:                                           ; preds = %bb19.i
  store i32 2147483647, ptr %v135.i, align 4
  %v140.i = load i32, ptr %v139.i, align 4
  %v28.not.not55.i = icmp ult i32 %v25, %v140.i
  br i1 %v28.not.not55.i, label %bb24.i, label %bb4.i

bb24.i:                                           ; preds = %bb20.i, %bb24.i
  %v54.i = phi i32 [ %v12.i.i, %bb24.i ], [ 2147483647, %bb20.i ]
  %v2756.i = phi i32 [ %v144.i, %bb24.i ], [ %v25, %bb20.i ]
  %v144.i = add i32 %v2756.i, 128
  %v36.i = load i32, ptr %v35.i, align 4
  %v37.i = mul i32 %v36.i, %v2756.i
  %v38.i = zext i32 %v37.i to i64
  %v42.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v38.i
  %v43.i = load i32, ptr %v42.i, align 4
  %v12.i.i = tail call i32 @llvm.smin.i32(i32 %v43.i, i32 %v54.i)
  store i32 %v12.i.i, ptr %v135.i, align 4
  %v28.not.not.i = icmp ult i32 %v144.i, %v140.i
  br i1 %v28.not.not.i, label %bb24.i, label %bb4.i

bb26.i:                                           ; preds = %bb14
  tail call void @llvm.trap() #9
  unreachable

bb27.i:                                           ; preds = %bb15.i
  tail call void @llvm.trap() #9
  unreachable

bb28.i:                                           ; preds = %bb16.i
  tail call void @llvm.trap() #9
  unreachable

bb29.i:                                           ; preds = %bb17.i
  tail call void @llvm.trap() #9
  unreachable

bb30.i:                                           ; preds = %bb18.i
  tail call void @llvm.trap() #9
  unreachable

bb31.i:                                           ; preds = %bb19.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min.exit54.i, %bb13.i
  %v105 = add i32 %v802, %v78
  %v106.not = icmp ult i32 %v105, %v76
  br i1 %v106.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_min_u32_cuda_entry_7719dff2e2bb523e(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v25 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v110 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v124 = icmp ult i64 %v6, 3
  br i1 %v124, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v36 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v32 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v29 = load i32, ptr %v5, align 4
  %v33 = load i32, ptr %v32, align 4
  %v37 = load i32, ptr %v36, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v74 = phi i32 [ %v37, %bb3 ], [ %v122, %entry ]
  %v73 = phi i32 [ %v33, %bb3 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v29, %bb3 ], [ %v120, %entry ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v127 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v131 = mul nuw i32 %v121, %v127
  %reass.add = add nuw i32 %v131, %v126
  %reass.mul = mul i32 %reass.add, %v120
  %v132 = add i32 %reass.mul, %v79
  %v81.not1 = icmp ult i32 %v132, %v76
  br i1 %v81.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v83.not = icmp eq i32 %v72, 0
  %v93.not = icmp eq i32 %v75, 0
  %v129.i = zext nneg i32 %v25 to i64
  %v135.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_0 to ptr), i64 %v129.i
  %v139.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v35.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v25, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v25, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v25, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v25, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v25, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v25, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v25, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v135.i, i64 4
  br i1 %v83.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v89.not = icmp eq i32 %v73, 0
  br i1 %v89.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v93.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v802 = phi i32 [ %v105, %bb20 ], [ %v132, %bb14.lr.ph.split.split ]
  %v802.frozen = freeze i32 %v802
  %v72.frozen = freeze i32 %v72
  %v88 = udiv i32 %v802.frozen, %v72.frozen
  %0 = mul i32 %v88, %v72.frozen
  %v85.decomposed = sub i32 %v802.frozen, %0
  %v95 = udiv i32 %v802, %v75
  %v24.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v85.decomposed, i32 %v114) #9
  %v25.i = extractvalue { i32, i1 } %v24.i, 1
  br i1 %v25.i, label %bb26.i, label %bb15.i

bb4.i:                                            ; preds = %bb24.i, %bb20.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v135.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v12.i.i.i = tail call i32 @llvm.umin.i32(i32 %v22.i.i, i32 %v14.i.i)
  store i32 %v12.i.i.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit14.i

bb1.i8.i:                                         ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit.i
  %v14.i11.i = load i32, ptr %v135.i, align 4
  %v22.i12.i = load i32, ptr %v21.i10.i, align 4
  %v12.i.i13.i = tail call i32 @llvm.umin.i32(i32 %v22.i12.i, i32 %v14.i11.i)
  store i32 %v12.i.i13.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit14.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit14.i: ; preds = %bb1.i8.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit22.i

bb1.i16.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit14.i
  %v14.i19.i = load i32, ptr %v135.i, align 4
  %v22.i20.i = load i32, ptr %v21.i18.i, align 4
  %v12.i.i21.i = tail call i32 @llvm.umin.i32(i32 %v22.i20.i, i32 %v14.i19.i)
  store i32 %v12.i.i21.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit22.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit22.i: ; preds = %bb1.i16.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit30.i

bb1.i24.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit22.i
  %v14.i27.i = load i32, ptr %v135.i, align 4
  %v22.i28.i = load i32, ptr %v21.i26.i, align 4
  %v12.i.i29.i = tail call i32 @llvm.umin.i32(i32 %v22.i28.i, i32 %v14.i27.i)
  store i32 %v12.i.i29.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit30.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit30.i: ; preds = %bb1.i24.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit38.i

bb1.i32.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit30.i
  %v14.i35.i = load i32, ptr %v135.i, align 4
  %v22.i36.i = load i32, ptr %v21.i34.i, align 4
  %v12.i.i37.i = tail call i32 @llvm.umin.i32(i32 %v22.i36.i, i32 %v14.i35.i)
  store i32 %v12.i.i37.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit38.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit38.i: ; preds = %bb1.i32.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit46.i

bb1.i40.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit38.i
  %v14.i43.i = load i32, ptr %v135.i, align 4
  %v22.i44.i = load i32, ptr %v21.i42.i, align 4
  %v12.i.i45.i = tail call i32 @llvm.umin.i32(i32 %v22.i44.i, i32 %v14.i43.i)
  store i32 %v12.i.i45.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit46.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit46.i: ; preds = %bb1.i40.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit54.i

bb1.i48.i:                                        ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit46.i
  %v14.i51.i = load i32, ptr %v135.i, align 4
  %v22.i52.i = load i32, ptr %v21.i50.i, align 4
  %v12.i.i53.i = tail call i32 @llvm.umin.i32(i32 %v22.i52.i, i32 %v14.i51.i)
  store i32 %v12.i.i53.i, ptr %v135.i, align 4
  br label %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit54.i

vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit54.i: ; preds = %bb1.i48.i, %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb13.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_.exit

bb13.i:                                           ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit54.i
  %v89.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_0 to ptr), align 4
  store i32 %v89.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_.exit

bb15.i:                                           ; preds = %bb14
  %v91 = urem i32 %v88, %v73
  %v92.i = extractvalue { i32, i1 } %v24.i, 0
  %v93.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v91, i32 %v115) #9
  %v94.i = extractvalue { i32, i1 } %v93.i, 1
  br i1 %v94.i, label %bb27.i, label %bb16.i

bb16.i:                                           ; preds = %bb15.i
  %v96.i = extractvalue { i32, i1 } %v93.i, 0
  %v97.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v95, i32 %v116) #9
  %v98.i = extractvalue { i32, i1 } %v97.i, 1
  br i1 %v98.i, label %bb28.i, label %bb17.i

bb17.i:                                           ; preds = %bb16.i
  %v100.i = extractvalue { i32, i1 } %v97.i, 0
  %v109.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92.i, i32 %v25) #9
  %v110.i = extractvalue { i32, i1 } %v109.i, 1
  br i1 %v110.i, label %bb29.i, label %bb18.i

bb18.i:                                           ; preds = %bb17.i
  %v113.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96.i, i32 %v109) #9
  %v114.i = extractvalue { i32, i1 } %v113.i, 1
  br i1 %v114.i, label %bb30.i, label %bb19.i

bb19.i:                                           ; preds = %bb18.i
  %v117.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100.i, i32 %v110) #9
  %v118.i = extractvalue { i32, i1 } %v117.i, 1
  br i1 %v118.i, label %bb31.i, label %bb20.i

bb20.i:                                           ; preds = %bb19.i
  store i32 -1, ptr %v135.i, align 4
  %v140.i = load i32, ptr %v139.i, align 4
  %v28.not.not55.i = icmp ult i32 %v25, %v140.i
  br i1 %v28.not.not55.i, label %bb24.i, label %bb4.i

bb24.i:                                           ; preds = %bb20.i, %bb24.i
  %v54.i = phi i32 [ %v12.i.i, %bb24.i ], [ -1, %bb20.i ]
  %v2756.i = phi i32 [ %v144.i, %bb24.i ], [ %v25, %bb20.i ]
  %v144.i = add i32 %v2756.i, 128
  %v36.i = load i32, ptr %v35.i, align 4
  %v37.i = mul i32 %v36.i, %v2756.i
  %v38.i = zext i32 %v37.i to i64
  %v42.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v38.i
  %v43.i = load i32, ptr %v42.i, align 4
  %v12.i.i = tail call i32 @llvm.umin.i32(i32 %v43.i, i32 %v54.i)
  store i32 %v12.i.i, ptr %v135.i, align 4
  %v28.not.not.i = icmp ult i32 %v144.i, %v140.i
  br i1 %v28.not.not.i, label %bb24.i, label %bb4.i

bb26.i:                                           ; preds = %bb14
  tail call void @llvm.trap() #9
  unreachable

bb27.i:                                           ; preds = %bb15.i
  tail call void @llvm.trap() #9
  unreachable

bb28.i:                                           ; preds = %bb16.i
  tail call void @llvm.trap() #9
  unreachable

bb29.i:                                           ; preds = %bb17.i
  tail call void @llvm.trap() #9
  unreachable

bb30.i:                                           ; preds = %bb18.i
  tail call void @llvm.trap() #9
  unreachable

bb31.i:                                           ; preds = %bb19.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_.exit: ; preds = %vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min.exit54.i, %bb13.i
  %v105 = add i32 %v802, %v78
  %v106.not = icmp ult i32 %v105, %v76
  br i1 %v106.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_mul_f32_cuda_entry_a95c9f8793f56034(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_2 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v24, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v24, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v24, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v24, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v24, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store float 1.000000e+00, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not55.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not55.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load float, ptr %v23.i, align 4
  %v22.i.i = load float, ptr %v21.i.i, align 4
  %v4.i.i.i = fmul contract float %v14.i.i, %v22.i.i
  store float %v4.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit14.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit.i
  %v14.i11.i = load float, ptr %v23.i, align 4
  %v22.i12.i = load float, ptr %v21.i10.i, align 4
  %v4.i.i13.i = fmul contract float %v14.i11.i, %v22.i12.i
  store float %v4.i.i13.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit14.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit14.i: ; preds = %bb1.i8.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit22.i

bb1.i16.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit14.i
  %v14.i19.i = load float, ptr %v23.i, align 4
  %v22.i20.i = load float, ptr %v21.i18.i, align 4
  %v4.i.i21.i = fmul contract float %v14.i19.i, %v22.i20.i
  store float %v4.i.i21.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit22.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit22.i: ; preds = %bb1.i16.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit30.i

bb1.i24.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit22.i
  %v14.i27.i = load float, ptr %v23.i, align 4
  %v22.i28.i = load float, ptr %v21.i26.i, align 4
  %v4.i.i29.i = fmul contract float %v14.i27.i, %v22.i28.i
  store float %v4.i.i29.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit30.i: ; preds = %bb1.i24.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit38.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit30.i
  %v14.i35.i = load float, ptr %v23.i, align 4
  %v22.i36.i = load float, ptr %v21.i34.i, align 4
  %v4.i.i37.i = fmul contract float %v14.i35.i, %v22.i36.i
  store float %v4.i.i37.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit38.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit38.i: ; preds = %bb1.i32.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit46.i

bb1.i40.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit38.i
  %v14.i43.i = load float, ptr %v23.i, align 4
  %v22.i44.i = load float, ptr %v21.i42.i, align 4
  %v4.i.i45.i = fmul contract float %v14.i43.i, %v22.i44.i
  store float %v4.i.i45.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit46.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit46.i: ; preds = %bb1.i40.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit54.i

bb1.i48.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit46.i
  %v14.i51.i = load float, ptr %v23.i, align 4
  %v22.i52.i = load float, ptr %v21.i50.i, align 4
  %v4.i.i53.i = fmul contract float %v14.i51.i, %v22.i52.i
  store float %v4.i.i53.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit54.i: ; preds = %bb1.i48.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit54.i
  %v91.i = load float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_2 to ptr), align 4
  store float %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi float [ %v57.i, %bb17.i ], [ 1.000000e+00, %bb14 ]
  %v2956.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2956.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2956.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw float, ptr %v1, i64 %v40.i
  %v45.i = load float, ptr %v44.i, align 4
  %v57.i = fmul contract float %v45.i, %v56.i
  store float %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_.exit54.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_mul_i32_cuda_entry_9147a409e1cd0ef7(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_10 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i19.i = icmp samesign ult i32 %v24, 16
  %v21.i23.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i31.i = icmp samesign ult i32 %v24, 8
  %v21.i35.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i43.i = icmp samesign ult i32 %v24, 4
  %v21.i47.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i55.i = icmp samesign ult i32 %v24, 2
  %v21.i59.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i67.i = icmp eq i32 %v24, 0
  %v21.i71.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 1, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not79.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not79.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v4.i.i.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i.i, i32 %v22.i.i) #9
  %v5.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 1
  br i1 %v5.i.i.i, label %bb2.i.i.i, label %_i32_as_std__ops__Mul___mul.exit.i.i

bb2.i.i.i:                                        ; preds = %bb1.i.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i.i:             ; preds = %bb1.i.i
  %v7.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 0
  store i32 %v7.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit18.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit.i
  %v14.i10.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i11.i, align 4
  %v4.i.i13.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i10.i, i32 %v22.i12.i) #9
  %v5.i.i14.i = extractvalue { i32, i1 } %v4.i.i13.i, 1
  br i1 %v5.i.i14.i, label %bb2.i.i17.i, label %_i32_as_std__ops__Mul___mul.exit.i15.i

bb2.i.i17.i:                                      ; preds = %bb1.i8.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i15.i:           ; preds = %bb1.i8.i
  %v7.i.i16.i = extractvalue { i32, i1 } %v4.i.i13.i, 0
  store i32 %v7.i.i16.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit18.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit18.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i15.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i19.i, label %bb1.i20.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit30.i

bb1.i20.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit18.i
  %v14.i22.i = load i32, ptr %v23.i, align 4
  %v22.i24.i = load i32, ptr %v21.i23.i, align 4
  %v4.i.i25.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i22.i, i32 %v22.i24.i) #9
  %v5.i.i26.i = extractvalue { i32, i1 } %v4.i.i25.i, 1
  br i1 %v5.i.i26.i, label %bb2.i.i29.i, label %_i32_as_std__ops__Mul___mul.exit.i27.i

bb2.i.i29.i:                                      ; preds = %bb1.i20.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i27.i:           ; preds = %bb1.i20.i
  %v7.i.i28.i = extractvalue { i32, i1 } %v4.i.i25.i, 0
  store i32 %v7.i.i28.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit30.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i27.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit18.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit42.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit30.i
  %v14.i34.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i35.i, align 4
  %v4.i.i37.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i34.i, i32 %v22.i36.i) #9
  %v5.i.i38.i = extractvalue { i32, i1 } %v4.i.i37.i, 1
  br i1 %v5.i.i38.i, label %bb2.i.i41.i, label %_i32_as_std__ops__Mul___mul.exit.i39.i

bb2.i.i41.i:                                      ; preds = %bb1.i32.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i39.i:           ; preds = %bb1.i32.i
  %v7.i.i40.i = extractvalue { i32, i1 } %v4.i.i37.i, 0
  store i32 %v7.i.i40.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit42.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit42.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i39.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i43.i, label %bb1.i44.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit54.i

bb1.i44.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit42.i
  %v14.i46.i = load i32, ptr %v23.i, align 4
  %v22.i48.i = load i32, ptr %v21.i47.i, align 4
  %v4.i.i49.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i46.i, i32 %v22.i48.i) #9
  %v5.i.i50.i = extractvalue { i32, i1 } %v4.i.i49.i, 1
  br i1 %v5.i.i50.i, label %bb2.i.i53.i, label %_i32_as_std__ops__Mul___mul.exit.i51.i

bb2.i.i53.i:                                      ; preds = %bb1.i44.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i51.i:           ; preds = %bb1.i44.i
  %v7.i.i52.i = extractvalue { i32, i1 } %v4.i.i49.i, 0
  store i32 %v7.i.i52.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit54.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i51.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit42.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i55.i, label %bb1.i56.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit66.i

bb1.i56.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit54.i
  %v14.i58.i = load i32, ptr %v23.i, align 4
  %v22.i60.i = load i32, ptr %v21.i59.i, align 4
  %v4.i.i61.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i58.i, i32 %v22.i60.i) #9
  %v5.i.i62.i = extractvalue { i32, i1 } %v4.i.i61.i, 1
  br i1 %v5.i.i62.i, label %bb2.i.i65.i, label %_i32_as_std__ops__Mul___mul.exit.i63.i

bb2.i.i65.i:                                      ; preds = %bb1.i56.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i63.i:           ; preds = %bb1.i56.i
  %v7.i.i64.i = extractvalue { i32, i1 } %v4.i.i61.i, 0
  store i32 %v7.i.i64.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit66.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit66.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i63.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit54.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb1.i68.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit78.i

bb1.i68.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit66.i
  %v14.i70.i = load i32, ptr %v23.i, align 4
  %v22.i72.i = load i32, ptr %v21.i71.i, align 4
  %v4.i.i73.i = tail call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v14.i70.i, i32 %v22.i72.i) #9
  %v5.i.i74.i = extractvalue { i32, i1 } %v4.i.i73.i, 1
  br i1 %v5.i.i74.i, label %bb2.i.i77.i, label %_i32_as_std__ops__Mul___mul.exit.i75.i

bb2.i.i77.i:                                      ; preds = %bb1.i68.i
  tail call void @llvm.trap() #9
  unreachable

_i32_as_std__ops__Mul___mul.exit.i75.i:           ; preds = %bb1.i68.i
  %v7.i.i76.i = extractvalue { i32, i1 } %v4.i.i73.i, 0
  store i32 %v7.i.i76.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit78.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit78.i: ; preds = %_i32_as_std__ops__Mul___mul.exit.i75.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit66.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit78.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_10 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi i32 [ %v57.i, %bb17.i ], [ 1, %bb14 ]
  %v2980.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2980.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2980.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v57.i = mul i32 %v56.i, %v45.i
  store i32 %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_.exit78.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_mul_u32_cuda_entry_9385d3dbc4636956(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_7 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i11.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i19.i = icmp samesign ult i32 %v24, 16
  %v21.i23.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i31.i = icmp samesign ult i32 %v24, 8
  %v21.i35.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i43.i = icmp samesign ult i32 %v24, 4
  %v21.i47.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i55.i = icmp samesign ult i32 %v24, 2
  %v21.i59.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i67.i = icmp eq i32 %v24, 0
  %v21.i71.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store i32 1, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not79.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not79.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load i32, ptr %v23.i, align 4
  %v22.i.i = load i32, ptr %v21.i.i, align 4
  %v4.i.i.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i.i, i32 %v22.i.i) #9
  %v5.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 1
  br i1 %v5.i.i.i, label %bb2.i.i.i, label %_u32_as_std__ops__Mul___mul.exit.i.i

bb2.i.i.i:                                        ; preds = %bb1.i.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i.i:             ; preds = %bb1.i.i
  %v7.i.i.i = extractvalue { i32, i1 } %v4.i.i.i, 0
  store i32 %v7.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit18.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit.i
  %v14.i10.i = load i32, ptr %v23.i, align 4
  %v22.i12.i = load i32, ptr %v21.i11.i, align 4
  %v4.i.i13.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i10.i, i32 %v22.i12.i) #9
  %v5.i.i14.i = extractvalue { i32, i1 } %v4.i.i13.i, 1
  br i1 %v5.i.i14.i, label %bb2.i.i17.i, label %_u32_as_std__ops__Mul___mul.exit.i15.i

bb2.i.i17.i:                                      ; preds = %bb1.i8.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i15.i:           ; preds = %bb1.i8.i
  %v7.i.i16.i = extractvalue { i32, i1 } %v4.i.i13.i, 0
  store i32 %v7.i.i16.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit18.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit18.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i15.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i19.i, label %bb1.i20.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit30.i

bb1.i20.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit18.i
  %v14.i22.i = load i32, ptr %v23.i, align 4
  %v22.i24.i = load i32, ptr %v21.i23.i, align 4
  %v4.i.i25.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i22.i, i32 %v22.i24.i) #9
  %v5.i.i26.i = extractvalue { i32, i1 } %v4.i.i25.i, 1
  br i1 %v5.i.i26.i, label %bb2.i.i29.i, label %_u32_as_std__ops__Mul___mul.exit.i27.i

bb2.i.i29.i:                                      ; preds = %bb1.i20.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i27.i:           ; preds = %bb1.i20.i
  %v7.i.i28.i = extractvalue { i32, i1 } %v4.i.i25.i, 0
  store i32 %v7.i.i28.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit30.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i27.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit18.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit42.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit30.i
  %v14.i34.i = load i32, ptr %v23.i, align 4
  %v22.i36.i = load i32, ptr %v21.i35.i, align 4
  %v4.i.i37.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i34.i, i32 %v22.i36.i) #9
  %v5.i.i38.i = extractvalue { i32, i1 } %v4.i.i37.i, 1
  br i1 %v5.i.i38.i, label %bb2.i.i41.i, label %_u32_as_std__ops__Mul___mul.exit.i39.i

bb2.i.i41.i:                                      ; preds = %bb1.i32.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i39.i:           ; preds = %bb1.i32.i
  %v7.i.i40.i = extractvalue { i32, i1 } %v4.i.i37.i, 0
  store i32 %v7.i.i40.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit42.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit42.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i39.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i43.i, label %bb1.i44.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit54.i

bb1.i44.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit42.i
  %v14.i46.i = load i32, ptr %v23.i, align 4
  %v22.i48.i = load i32, ptr %v21.i47.i, align 4
  %v4.i.i49.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i46.i, i32 %v22.i48.i) #9
  %v5.i.i50.i = extractvalue { i32, i1 } %v4.i.i49.i, 1
  br i1 %v5.i.i50.i, label %bb2.i.i53.i, label %_u32_as_std__ops__Mul___mul.exit.i51.i

bb2.i.i53.i:                                      ; preds = %bb1.i44.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i51.i:           ; preds = %bb1.i44.i
  %v7.i.i52.i = extractvalue { i32, i1 } %v4.i.i49.i, 0
  store i32 %v7.i.i52.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit54.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i51.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit42.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i55.i, label %bb1.i56.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit66.i

bb1.i56.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit54.i
  %v14.i58.i = load i32, ptr %v23.i, align 4
  %v22.i60.i = load i32, ptr %v21.i59.i, align 4
  %v4.i.i61.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i58.i, i32 %v22.i60.i) #9
  %v5.i.i62.i = extractvalue { i32, i1 } %v4.i.i61.i, 1
  br i1 %v5.i.i62.i, label %bb2.i.i65.i, label %_u32_as_std__ops__Mul___mul.exit.i63.i

bb2.i.i65.i:                                      ; preds = %bb1.i56.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i63.i:           ; preds = %bb1.i56.i
  %v7.i.i64.i = extractvalue { i32, i1 } %v4.i.i61.i, 0
  store i32 %v7.i.i64.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit66.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit66.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i63.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit54.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb1.i68.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit78.i

bb1.i68.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit66.i
  %v14.i70.i = load i32, ptr %v23.i, align 4
  %v22.i72.i = load i32, ptr %v21.i71.i, align 4
  %v4.i.i73.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14.i70.i, i32 %v22.i72.i) #9
  %v5.i.i74.i = extractvalue { i32, i1 } %v4.i.i73.i, 1
  br i1 %v5.i.i74.i, label %bb2.i.i77.i, label %_u32_as_std__ops__Mul___mul.exit.i75.i

bb2.i.i77.i:                                      ; preds = %bb1.i68.i
  tail call void @llvm.trap() #9
  unreachable

_u32_as_std__ops__Mul___mul.exit.i75.i:           ; preds = %bb1.i68.i
  %v7.i.i76.i = extractvalue { i32, i1 } %v4.i.i73.i, 0
  store i32 %v7.i.i76.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit78.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit78.i: ; preds = %_u32_as_std__ops__Mul___mul.exit.i75.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit66.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i67.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit78.i
  %v91.i = load i32, ptr addrspacecast (ptr addrspace(3) @__shared_mem_7 to ptr), align 4
  store i32 %v91.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi i32 [ %v57.i, %bb17.i ], [ 1, %bb14 ]
  %v2980.i = phi i32 [ %v97.i, %bb17.i ], [ %v24, %bb14 ]
  %v97.i = add i32 %v2980.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2980.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw i32, ptr %v1, i64 %v40.i
  %v45.i = load i32, ptr %v44.i, align 4
  %v57.i = mul i32 %v56.i, %v45.i
  store i32 %v57.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v97.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_.exit78.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @reduce_sq_norm_cuda_entry_0d630c0411aeeebb(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, i64 %v2, ptr writeonly captures(none) %v3, i64 %v4, ptr readonly captures(none) %v5, i64 %v6) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v116 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v117 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v118 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v120 = icmp ult i64 %v6, 3
  br i1 %v120, label %bb7, label %bb3

bb3:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v5, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v5, i64 4
  %v28 = load i32, ptr %v5, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb7

bb7:                                              ; preds = %entry, %bb3
  %v73 = phi i32 [ %v36, %bb3 ], [ %v118, %entry ]
  %v72 = phi i32 [ %v32, %bb3 ], [ %v117, %entry ]
  %v71 = phi i32 [ %v28, %bb3 ], [ %v116, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v122 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v123 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v127 = mul nuw i32 %v117, %v123
  %reass.add = add nuw i32 %v127, %v122
  %reass.mul = mul i32 %reass.add, %v116
  %v128 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v128, %v75
  br i1 %v80.not1, label %bb14.lr.ph, label %bb23

bb14.lr.ph:                                       ; preds = %bb7
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v17.i = zext nneg i32 %v24 to i64
  %v23.i = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_9 to ptr), i64 %v17.i
  %v27.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v37.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v6.not.i.i = icmp samesign ult i32 %v24, 64
  %v21.i.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 256
  %v6.not.i7.i = icmp samesign ult i32 %v24, 32
  %v21.i10.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 128
  %v6.not.i15.i = icmp samesign ult i32 %v24, 16
  %v21.i18.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 64
  %v6.not.i23.i = icmp samesign ult i32 %v24, 8
  %v21.i26.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 32
  %v6.not.i31.i = icmp samesign ult i32 %v24, 4
  %v21.i34.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 16
  %v6.not.i39.i = icmp samesign ult i32 %v24, 2
  %v21.i42.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 8
  %v6.not.i47.i = icmp eq i32 %v24, 0
  %v21.i50.i = getelementptr inbounds nuw i8, ptr %v23.i, i64 4
  br i1 %v82.not, label %bb39, label %bb14.lr.ph.split

bb14.lr.ph.split:                                 ; preds = %bb14.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb41, label %bb14.lr.ph.split.split

bb14.lr.ph.split.split:                           ; preds = %bb14.lr.ph.split
  br i1 %v92.not, label %bb42, label %bb14

bb14:                                             ; preds = %bb14.lr.ph.split.split, %bb20
  %v792 = phi i32 [ %v104, %bb20 ], [ %v128, %bb14.lr.ph.split.split ]
  store float 0.000000e+00, ptr %v23.i, align 4
  %v28.i = load i32, ptr %v27.i, align 4
  %v30.not.not55.i = icmp ult i32 %v24, %v28.i
  br i1 %v30.not.not55.i, label %bb17.i, label %bb4.i

bb4.i:                                            ; preds = %bb17.i, %bb14
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i.i, label %bb1.i.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i

bb1.i.i:                                          ; preds = %bb4.i
  %v14.i.i = load float, ptr %v23.i, align 4
  %v22.i.i = load float, ptr %v21.i.i, align 4
  %v4.i.i.i = fadd contract float %v14.i.i, %v22.i.i
  store float %v4.i.i.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i: ; preds = %bb1.i.i, %bb4.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i7.i, label %bb1.i8.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i

bb1.i8.i:                                         ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i
  %v14.i11.i = load float, ptr %v23.i, align 4
  %v22.i12.i = load float, ptr %v21.i10.i, align 4
  %v4.i.i13.i = fadd contract float %v14.i11.i, %v22.i12.i
  store float %v4.i.i13.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i: ; preds = %bb1.i8.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i15.i, label %bb1.i16.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i

bb1.i16.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i
  %v14.i19.i = load float, ptr %v23.i, align 4
  %v22.i20.i = load float, ptr %v21.i18.i, align 4
  %v4.i.i21.i = fadd contract float %v14.i19.i, %v22.i20.i
  store float %v4.i.i21.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i: ; preds = %bb1.i16.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit14.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i23.i, label %bb1.i24.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i

bb1.i24.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i
  %v14.i27.i = load float, ptr %v23.i, align 4
  %v22.i28.i = load float, ptr %v21.i26.i, align 4
  %v4.i.i29.i = fadd contract float %v14.i27.i, %v22.i28.i
  store float %v4.i.i29.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i: ; preds = %bb1.i24.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit22.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i31.i, label %bb1.i32.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i

bb1.i32.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i
  %v14.i35.i = load float, ptr %v23.i, align 4
  %v22.i36.i = load float, ptr %v21.i34.i, align 4
  %v4.i.i37.i = fadd contract float %v14.i35.i, %v22.i36.i
  store float %v4.i.i37.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i: ; preds = %bb1.i32.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit30.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i39.i, label %bb1.i40.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i

bb1.i40.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i
  %v14.i43.i = load float, ptr %v23.i, align 4
  %v22.i44.i = load float, ptr %v21.i42.i, align 4
  %v4.i.i45.i = fadd contract float %v14.i43.i, %v22.i44.i
  store float %v4.i.i45.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i: ; preds = %bb1.i40.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit38.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb1.i48.i, label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i

bb1.i48.i:                                        ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i
  %v14.i51.i = load float, ptr %v23.i, align 4
  %v22.i52.i = load float, ptr %v21.i50.i, align 4
  %v4.i.i53.i = fadd contract float %v14.i51.i, %v22.i52.i
  store float %v4.i.i53.i, ptr %v23.i, align 4
  br label %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i

_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i: ; preds = %bb1.i48.i, %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit46.i
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br i1 %v6.not.i47.i, label %bb12.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_.exit

bb12.i:                                           ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i
  %v92.i = load float, ptr addrspacecast (ptr addrspace(3) @__shared_mem_9 to ptr), align 4
  store float %v92.i, ptr %v3, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_.exit

bb17.i:                                           ; preds = %bb14, %bb17.i
  %v56.i = phi float [ %v58.i, %bb17.i ], [ 0.000000e+00, %bb14 ]
  %v2956.i = phi i32 [ %v98.i, %bb17.i ], [ %v24, %bb14 ]
  %v98.i = add i32 %v2956.i, 128
  %v38.i = load i32, ptr %v37.i, align 4
  %v39.i = mul i32 %v38.i, %v2956.i
  %v40.i = zext i32 %v39.i to i64
  %v44.i = getelementptr inbounds nuw float, ptr %v1, i64 %v40.i
  %v45.i = load float, ptr %v44.i, align 4
  %v57.i = fmul contract float %v45.i, %v45.i
  %v58.i = fadd contract float %v57.i, %v56.i
  store float %v58.i, ptr %v23.i, align 4
  %v30.not.not.i = icmp ult i32 %v98.i, %v28.i
  br i1 %v30.not.not.i, label %bb17.i, label %bb4.i

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_.exit: ; preds = %_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_.exit54.i, %bb12.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb20, label %bb23

bb20:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb14

bb23:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_.exit, %bb7
  ret void

bb39:                                             ; preds = %bb14.lr.ph
  tail call void @llvm.trap() #9
  unreachable

bb41:                                             ; preds = %bb14.lr.ph.split
  tail call void @llvm.trap() #9
  unreachable

bb42:                                             ; preds = %bb14.lr.ph.split.split
  tail call void @llvm.trap() #9
  unreachable
}

; Function Attrs: convergent nounwind
define ptx_kernel void @repeat_cuda_entry_136129c3b46edf0e(ptr readonly captures(none) %v0, ptr readonly captures(none) %v1, ptr writeonly captures(none) %v2, i64 %v3, ptr readonly captures(none) %v4, i64 %v5, ptr readonly captures(none) %v6, i64 %v7) #0 {
entry:
  %v24 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #9
  %v108 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #9
  %v109 = tail call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #9
  %v113 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #9
  %v114 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #9
  %v115 = tail call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #9
  %v119 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #9
  %v120 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #9
  %v121 = tail call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #9
  %v123 = icmp ult i64 %v7, 3
  br i1 %v123, label %bb6, label %bb2

bb2:                                              ; preds = %entry
  %v35 = getelementptr inbounds nuw i8, ptr %v6, i64 8
  %v31 = getelementptr inbounds nuw i8, ptr %v6, i64 4
  %v28 = load i32, ptr %v6, align 4
  %v32 = load i32, ptr %v31, align 4
  %v36 = load i32, ptr %v35, align 4
  br label %bb6

bb6:                                              ; preds = %entry, %bb2
  %v73 = phi i32 [ %v36, %bb2 ], [ %v121, %entry ]
  %v72 = phi i32 [ %v32, %bb2 ], [ %v120, %entry ]
  %v71 = phi i32 [ %v28, %bb2 ], [ %v119, %entry ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #9
  %v125 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #9
  %v126 = tail call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #9
  %v130 = mul nuw i32 %v120, %v126
  %reass.add = add nuw i32 %v130, %v125
  %reass.mul = mul i32 %reass.add, %v119
  %v131 = add i32 %reass.mul, %v78
  %v80.not1 = icmp ult i32 %v131, %v75
  br i1 %v80.not1, label %bb13.lr.ph, label %bb22

bb13.lr.ph:                                       ; preds = %bb6
  %v82.not = icmp eq i32 %v71, 0
  %v92.not = icmp eq i32 %v74, 0
  %v115.i = getelementptr inbounds nuw i8, ptr %v0, i64 4
  %v118.i = getelementptr inbounds nuw i8, ptr %v0, i64 8
  %v121.i = getelementptr inbounds nuw i8, ptr %v0, i64 12
  %v42.i = getelementptr inbounds nuw i8, ptr %v0, i64 16
  %v45.i = getelementptr inbounds nuw i8, ptr %v0, i64 20
  %v49.i = getelementptr inbounds nuw i8, ptr %v0, i64 24
  %v53.i = getelementptr inbounds nuw i8, ptr %v0, i64 28
  %v62.i = getelementptr inbounds nuw i8, ptr %v1, i64 4
  %v64.i = getelementptr inbounds nuw i8, ptr %v1, i64 8
  %v66.i = getelementptr inbounds nuw i8, ptr %v1, i64 12
  %v128.i = getelementptr inbounds nuw i8, ptr %v1, i64 16
  %v133.i = getelementptr inbounds nuw i8, ptr %v1, i64 20
  %v139.i = getelementptr inbounds nuw i8, ptr %v1, i64 24
  %v145.i = getelementptr inbounds nuw i8, ptr %v1, i64 28
  br i1 %v82.not, label %bb38, label %bb13.lr.ph.split

bb13.lr.ph.split:                                 ; preds = %bb13.lr.ph
  %v88.not = icmp eq i32 %v72, 0
  br i1 %v88.not, label %bb40, label %bb13.lr.ph.split.split

bb13.lr.ph.split.split:                           ; preds = %bb13.lr.ph.split
  br i1 %v92.not, label %bb41, label %bb13

bb13:                                             ; preds = %bb13.lr.ph.split.split, %bb19
  %v792 = phi i32 [ %v104, %bb19 ], [ %v131, %bb13.lr.ph.split.split ]
  %v792.frozen = freeze i32 %v792
  %v71.frozen = freeze i32 %v71
  %v87 = udiv i32 %v792.frozen, %v71.frozen
  %0 = mul i32 %v87, %v71.frozen
  %v84.decomposed = sub i32 %v792.frozen, %0
  %v94 = udiv i32 %v792, %v74
  %v26.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v84.decomposed, i32 %v113) #9
  %v27.i = extractvalue { i32, i1 } %v26.i, 1
  br i1 %v27.i, label %bb12.i, label %bb5.i

bb2.i:                                            ; preds = %bb10.i
  %v12.not.i.i = icmp eq i32 %v120.i, 0
  br i1 %v12.not.i.i, label %bb1.i.i, label %bb5.i.i

bb1.i.i:                                          ; preds = %bb5.i.i, %bb2.i
  %spec.select2.i.i = phi i32 [ %v24.i.i, %bb5.i.i ], [ 0, %bb2.i ]
  %v30.i.i = mul i32 %spec.select2.i.i, %v120.i
  %v31.i.i = sub i32 %v102.i, %v30.i.i
  %v33.i.i = icmp eq i32 %v117.i, 0
  br i1 %v33.i.i, label %bb10.i.i, label %bb14.i.i

bb5.i.i:                                          ; preds = %bb2.i
  %v24.i.i = udiv i32 %v102.i, %v120.i
  br label %bb1.i.i

bb10.i.i:                                         ; preds = %bb14.i.i, %bb1.i.i
  %spec.select.i.i = phi i32 [ %v46.i.i, %bb14.i.i ], [ 0, %bb1.i.i ]
  %v52.i.i = mul i32 %spec.select.i.i, %v117.i
  %v53.i.i = sub i32 %v31.i.i, %v52.i.i
  %v54.i.i = icmp eq i32 %v122.i, 0
  br i1 %v54.i.i, label %vortx_shaders__linalg__shape__Shape__decompose.exit.i, label %bb22.i.i

bb14.i.i:                                         ; preds = %bb1.i.i
  %v46.i.i = udiv i32 %v31.i.i, %v117.i
  br label %bb10.i.i

bb22.i.i:                                         ; preds = %bb10.i.i
  %v67.i.i = udiv i32 %v53.i.i, %v122.i
  br label %vortx_shaders__linalg__shape__Shape__decompose.exit.i

vortx_shaders__linalg__shape__Shape__decompose.exit.i: ; preds = %bb22.i.i, %bb10.i.i
  %spec.select1.i.i = phi i32 [ %v67.i.i, %bb22.i.i ], [ 0, %bb10.i.i ]
  %v73.i.i = mul i32 %spec.select1.i.i, %v122.i
  %v74.i.i = sub i32 %v53.i.i, %v73.i.i
  %v43.i = load i32, ptr %v42.i, align 4
  %v44.i = mul i32 %v43.i, %spec.select2.i.i
  %v46.i = load i32, ptr %v45.i, align 4
  %v47.i = mul i32 %v46.i, %spec.select.i.i
  %v48.i = add i32 %v47.i, %v44.i
  %v50.i = load i32, ptr %v49.i, align 4
  %v51.i = mul i32 %v50.i, %spec.select1.i.i
  %v52.i = add i32 %v48.i, %v51.i
  %v54.i = load i32, ptr %v53.i, align 4
  %v55.i = mul i32 %v54.i, %v74.i.i
  %v56.i = add i32 %v52.i, %v55.i
  %v57.i = zext i32 %v56.i to i64
  %v61.i = load i32, ptr %v1, align 4
  %v63.i = load i32, ptr %v62.i, align 4
  %v65.i = load i32, ptr %v64.i, align 4
  %v67.i = load i32, ptr %v66.i, align 4
  %v24.not.i.i = icmp eq i32 %v61.i, 0
  br i1 %v24.not.i.i, label %bb5.i13.i, label %bb1.i11.i

bb1.i11.i:                                        ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  %v31.not.i.i = icmp eq i32 %v63.i, 0
  br i1 %v31.not.i.i, label %bb6.i.i, label %bb2.i.i

bb2.i.i:                                          ; preds = %bb1.i11.i
  %v38.not.i.i = icmp eq i32 %v65.i, 0
  br i1 %v38.not.i.i, label %bb7.i.i, label %bb3.i.i

bb3.i.i:                                          ; preds = %bb2.i.i
  %v45.not.i.i = icmp eq i32 %v67.i, 0
  br i1 %v45.not.i.i, label %bb8.i.i, label %_glamx__UVec4_as_std__ops__Rem___rem.exit.i

bb5.i13.i:                                        ; preds = %vortx_shaders__linalg__shape__Shape__decompose.exit.i
  tail call void @llvm.trap() #9
  unreachable

bb6.i.i:                                          ; preds = %bb1.i11.i
  tail call void @llvm.trap() #9
  unreachable

bb7.i.i:                                          ; preds = %bb2.i.i
  tail call void @llvm.trap() #9
  unreachable

bb8.i.i:                                          ; preds = %bb3.i.i
  tail call void @llvm.trap() #9
  unreachable

_glamx__UVec4_as_std__ops__Rem___rem.exit.i:      ; preds = %bb3.i.i
  %v40.i.i = urem i32 %spec.select1.i.i, %v65.i
  %v33.i12.i = urem i32 %spec.select.i.i, %v63.i
  %v26.i.i = urem i32 %spec.select2.i.i, %v61.i
  %v47.i.i = urem i32 %v74.i.i, %v67.i
  %v129.i = load i32, ptr %v128.i, align 4
  %v130.i = mul i32 %v129.i, %v26.i.i
  %v134.i = load i32, ptr %v133.i, align 4
  %v135.i = mul i32 %v134.i, %v33.i12.i
  %v136.i = add i32 %v135.i, %v130.i
  %v140.i = load i32, ptr %v139.i, align 4
  %v141.i = mul i32 %v140.i, %v40.i.i
  %v142.i = add i32 %v136.i, %v141.i
  %v146.i = load i32, ptr %v145.i, align 4
  %v147.i = mul i32 %v146.i, %v47.i.i
  %v148.i = add i32 %v142.i, %v147.i
  %v149.i = zext i32 %v148.i to i64
  %v157.i = getelementptr inbounds nuw float, ptr %v4, i64 %v149.i
  %v158.i = load float, ptr %v157.i, align 4
  %v160.i = getelementptr inbounds nuw float, ptr %v2, i64 %v57.i
  store float %v158.i, ptr %v160.i, align 4
  br label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_.exit

bb5.i:                                            ; preds = %bb13
  %v90 = urem i32 %v87, %v72
  %v82.i = extractvalue { i32, i1 } %v26.i, 0
  %v83.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v90, i32 %v114) #9
  %v84.i = extractvalue { i32, i1 } %v83.i, 1
  br i1 %v84.i, label %bb13.i, label %bb6.i

bb6.i:                                            ; preds = %bb5.i
  %v86.i = extractvalue { i32, i1 } %v83.i, 0
  %v87.i = tail call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v94, i32 %v115) #9
  %v88.i = extractvalue { i32, i1 } %v87.i, 1
  br i1 %v88.i, label %bb14.i, label %bb7.i

bb7.i:                                            ; preds = %bb6.i
  %v90.i = extractvalue { i32, i1 } %v87.i, 0
  %v99.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v82.i, i32 %v24) #9
  %v100.i = extractvalue { i32, i1 } %v99.i, 1
  br i1 %v100.i, label %bb15.i, label %bb8.i

bb8.i:                                            ; preds = %bb7.i
  %v102.i = extractvalue { i32, i1 } %v99.i, 0
  %v103.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v86.i, i32 %v108) #9
  %v104.i = extractvalue { i32, i1 } %v103.i, 1
  br i1 %v104.i, label %bb16.i, label %bb9.i

bb9.i:                                            ; preds = %bb8.i
  %v107.i = tail call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v90.i, i32 %v109) #9
  %v108.i = extractvalue { i32, i1 } %v107.i, 1
  br i1 %v108.i, label %bb17.i, label %bb10.i

bb10.i:                                           ; preds = %bb9.i
  %v114.i = load i32, ptr %v0, align 4
  %v116.i = load i32, ptr %v115.i, align 4
  %v119.i = load i32, ptr %v118.i, align 4
  %v122.i = load i32, ptr %v121.i, align 4
  %v117.i = mul i32 %v122.i, %v119.i
  %v120.i = mul i32 %v117.i, %v116.i
  %v123.i = mul i32 %v120.i, %v114.i
  %v124.not.i = icmp ult i32 %v102.i, %v123.i
  br i1 %v124.not.i, label %bb2.i, label %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_.exit

bb12.i:                                           ; preds = %bb13
  tail call void @llvm.trap() #9
  unreachable

bb13.i:                                           ; preds = %bb5.i
  tail call void @llvm.trap() #9
  unreachable

bb14.i:                                           ; preds = %bb6.i
  tail call void @llvm.trap() #9
  unreachable

bb15.i:                                           ; preds = %bb7.i
  tail call void @llvm.trap() #9
  unreachable

bb16.i:                                           ; preds = %bb8.i
  tail call void @llvm.trap() #9
  unreachable

bb17.i:                                           ; preds = %bb9.i
  tail call void @llvm.trap() #9
  unreachable

_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_.exit: ; preds = %_glamx__UVec4_as_std__ops__Rem___rem.exit.i, %bb10.i
  %v104 = add i32 %v792, %v77
  %v105.not = icmp ult i32 %v104, %v75
  br i1 %v105.not, label %bb19, label %bb22

bb19:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_.exit
  tail call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #9
  br label %bb13

bb22:                                             ; preds = %_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_.exit, %bb6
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

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32) #4

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #4

; Function Attrs: nofree nosync nounwind memory(none)
declare noundef i32 @__nvvm_reflect(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.ftz.f(float, float, float) #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #6

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #8

attributes #0 = { convergent nounwind }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nofree nosync nounwind memory(none) "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #9 = { convergent }
attributes #10 = { nounwind }

!llvm.ident = !{!0}
!nvvmir.version = !{!1}

!0 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1 = !{i32 2, i32 0}
