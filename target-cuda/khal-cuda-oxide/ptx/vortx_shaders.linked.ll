; ModuleID = 'llvm-link'
source_filename = "llvm-link"
target datalayout = "e-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@llvm.used = appending global [24 x ptr] [ptr @contiguous_cuda_entry_6c8a092756f20c36, ptr @contiguous_with_offset_cuda_entry_730898f1e627395f, ptr @gemm_naive_cuda_entry_7c653b54ed65ef8f, ptr @gemm_tiled_cuda_entry_21aa8599370d695c, ptr @gpu_add_cuda_entry_2a8e78d1ecd9fc94, ptr @gpu_copy_cuda_entry_ffa93d26528da195, ptr @gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a90, ptr @gpu_div_cuda_entry_865343e0959a920e, ptr @gpu_mul_cuda_entry_239868a540f343ef, ptr @gpu_sub_cuda_entry_e94075e99138db0f, ptr @reduce_add_f32_cuda_entry_f78190141748e045, ptr @reduce_add_i32_cuda_entry_bef18bb3c5d9cef1, ptr @reduce_add_u32_cuda_entry_acb034c2382b2864, ptr @reduce_max_f32_cuda_entry_a05c26155a54d6e7, ptr @reduce_max_i32_cuda_entry_38e9e429508b9747, ptr @reduce_max_u32_cuda_entry_1f11ed5faf5641a7, ptr @reduce_min_f32_cuda_entry_acce11c934fa7efe, ptr @reduce_min_i32_cuda_entry_df8859089b3c2372, ptr @reduce_min_u32_cuda_entry_7719dff2e2bb523e, ptr @reduce_mul_f32_cuda_entry_a95c9f8793f56034, ptr @reduce_mul_i32_cuda_entry_9147a409e1cd0ef7, ptr @reduce_mul_u32_cuda_entry_9385d3dbc4636956, ptr @reduce_sq_norm_cuda_entry_0d630c0411aeeebb, ptr @repeat_cuda_entry_136129c3b46edf0e], section "llvm.metadata"
@__shared_mem_14 = addrspace(3) global [1040 x float] zeroinitializer, align 4
@__shared_mem_13 = addrspace(3) global [1088 x float] zeroinitializer, align 4
@__shared_mem_12 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_11 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_10 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_9 = addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_8 = addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_7 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_6 = addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_5 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_4 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_3 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@__shared_mem_2 = addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_1 = addrspace(3) global [128 x float] zeroinitializer, align 4
@__shared_mem_0 = addrspace(3) global [128 x i32] zeroinitializer, align 4
@.str = private unnamed_addr constant [11 x i8] c"__CUDA_FTZ\00", align 1

; Function Attrs: convergent
define ptx_kernel void @contiguous_cuda_entry_6c8a092756f20c36(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca { i32, i32, i32 }, align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca [3 x i32], align 4
  %v21 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v22 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v23 = icmp ult i64 0, %v120
  br i1 %v23, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v24 = extractvalue { ptr, i64 } %v16, 0
  %v25 = getelementptr inbounds i32, ptr %v24, i64 0
  %v26 = load i32, ptr %v25, align 4
  %v27 = icmp ult i64 1, %v120
  br i1 %v27, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v28 = extractvalue { ptr, i64 } %v16, 0
  %v29 = getelementptr inbounds i32, ptr %v28, i64 1
  %v30 = load i32, ptr %v29, align 4
  %v31 = icmp ult i64 2, %v120
  br i1 %v31, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v32 = extractvalue { ptr, i64 } %v16, 0
  %v33 = getelementptr inbounds i32, ptr %v32, i64 2
  %v34 = load i32, ptr %v33, align 4
  %v35 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  store i32 %v26, ptr %v35, align 4
  %v36 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  store i32 %v30, ptr %v36, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  store i32 %v34, ptr %v37, align 4
  %v38 = load [3 x i32], ptr %v19, align 4
  %v39 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v40 = insertvalue { i32, [3 x i32] } %v39, [3 x i32] %v38, 1
  %v41 = extractvalue { i32, [3 x i32] } %v40, 0
  %v42 = extractvalue { i32, [3 x i32] } %v40, 1, 0
  %v43 = extractvalue { i32, [3 x i32] } %v40, 1, 1
  %v44 = extractvalue { i32, [3 x i32] } %v40, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v45 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v46 = extractvalue { i32, [3 x i32] } %v45, 0
  %v47 = extractvalue { i32, [3 x i32] } %v45, 1, 0
  %v48 = extractvalue { i32, [3 x i32] } %v45, 1, 1
  %v49 = extractvalue { i32, [3 x i32] } %v45, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v50 = phi i32 [ %v41, %bb4 ], [ %v46, %bb5 ]
  %v51 = phi i32 [ %v42, %bb4 ], [ %v47, %bb5 ]
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = insertvalue { i32, [3 x i32] } undef, i32 %v50, 0
  %v55 = insertvalue { i32, [3 x i32] } %v54, i32 %v51, 1, 0
  %v56 = insertvalue { i32, [3 x i32] } %v55, i32 %v52, 1, 1
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 2
  %v58 = extractvalue { i32, [3 x i32] } %v57, 0
  %v59 = zext i32 %v58 to i64
  %v60 = icmp eq i64 %v59, 0
  br i1 %v60, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v61 = icmp eq i64 %v59, 1
  br i1 %v61, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v62 = extractvalue { i32, [3 x i32] } %v57, 1
  store [3 x i32] %v62, ptr %v20, align 4
  %v63 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 0
  %v64 = load i32, ptr %v63, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 1
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 2
  %v68 = load i32, ptr %v67, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v69 = phi i32 [ %v117, %bb9 ], [ %v64, %bb10 ]
  %v70 = phi i32 [ %v118, %bb9 ], [ %v66, %bb10 ]
  %v71 = phi i32 [ %v119, %bb9 ], [ %v68, %bb10 ]
  %v72 = mul i32 %v69, %v70
  %v73 = mul i32 %v72, %v71
  %v74 = mul i32 %v117, %v118
  %v75 = mul i32 %v74, %v119
  %v76 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v77 = phi i32 [ %v102, %bb21 ], [ %v129, %bb34 ]
  %v78 = icmp ult i32 %v77, %v73
  %v79 = xor i1 %v78, true
  br i1 %v79, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v80 = icmp eq i32 %v69, 0
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v82 = urem i32 %v77, %v69
  %v83 = icmp eq i32 %v69, 0
  %v84 = xor i1 %v83, true
  br i1 %v84, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v85 = udiv i32 %v77, %v69
  %v86 = icmp eq i32 %v70, 0
  %v87 = xor i1 %v86, true
  br i1 %v87, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v88 = urem i32 %v85, %v70
  %v89 = mul i32 %v69, %v70
  %v90 = icmp eq i32 %v89, 0
  %v91 = xor i1 %v90, true
  br i1 %v91, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v92 = udiv i32 %v77, %v89
  %v93 = insertvalue { i32, i32, i32 } undef, i32 %v82, 0
  %v94 = insertvalue { i32, i32, i32 } %v93, i32 %v88, 1
  %v95 = insertvalue { i32, i32, i32 } %v94, i32 %v92, 2
  %v96 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v95, 0
  %v97 = extractvalue { { i32, i32, i32 } } %v96, 0
  %v98 = extractvalue { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { i32, i32, i32 } %v97, 1
  %v100 = extractvalue { i32, i32, i32 } %v97, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_(ptr %v21, i32 %v98, i32 %v99, i32 %v100) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v102 = add i32 %v77, %v75
  %v103 = icmp ult i32 %v102, %v73
  %v104 = xor i1 %v103, true
  br i1 %v104, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v106 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v107 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v108 = insertvalue { i32, i32, i32 } undef, i32 %v22, 0
  %v109 = insertvalue { i32, i32, i32 } %v108, i32 %v106, 1
  %v110 = insertvalue { i32, i32, i32 } %v109, i32 %v107, 2
  store { i32, i32, i32 } %v110, ptr %v17, align 4
  %v111 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v112 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v114 = insertvalue { i32, i32, i32 } undef, i32 %v111, 0
  %v115 = insertvalue { i32, i32, i32 } %v114, i32 %v112, 1
  %v116 = insertvalue { i32, i32, i32 } %v115, i32 %v113, 2
  store { i32, i32, i32 } %v116, ptr %v18, align 4
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v120 = extractvalue { ptr, i64 } %v16, 1
  %v121 = icmp uge i64 %v120, 3
  %v122 = xor i1 %v121, true
  br i1 %v122, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v124 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v125 = mul i32 %v123, %v117
  %v126 = add i32 %v76, %v125
  %v127 = mul i32 %v124, %v117
  %v128 = mul i32 %v127, %v118
  %v129 = add i32 %v126, %v128
  %v130 = bitcast ptr %v18 to ptr
  %v131 = bitcast ptr %v17 to ptr
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v130, 0
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, ptr %v131, 1
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, ptr %v13, 2
  %v135 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, { ptr, i64 } %v14, 3
  %v136 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v21, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @contiguous_with_offset_cuda_entry_730898f1e627395f(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v2, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v4, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi { ptr, i64 } [ %v9, %entry ]
  %v16 = phi { ptr, i64 } [ %v11, %entry ]
  %v17 = phi ptr [ %v5, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v136, { ptr, i64 } %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v138, ptr %v17, 5
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gemm_naive_cuda_entry_7c653b54ed65ef8f(ptr %v0, ptr %v1, ptr %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6, ptr %v7, i64 %v8, ptr %v9, i64 %v10) #0 {
entry:
  %v11 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v4, 1
  %v13 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v14 = insertvalue { ptr, i64 } %v13, i64 %v6, 1
  %v15 = insertvalue { ptr, i64 } undef, ptr %v7, 0
  %v16 = insertvalue { ptr, i64 } %v15, i64 %v8, 1
  %v17 = insertvalue { ptr, i64 } undef, ptr %v9, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 %v10, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v19 = phi ptr [ %v0, %entry ]
  %v20 = phi ptr [ %v1, %entry ]
  %v21 = phi ptr [ %v2, %entry ]
  %v22 = phi { ptr, i64 } [ %v12, %entry ]
  %v23 = phi { ptr, i64 } [ %v14, %entry ]
  %v24 = phi { ptr, i64 } [ %v16, %entry ]
  %v25 = phi { ptr, i64 } [ %v18, %entry ]
  %v26 = alloca { i32, i32, i32 }, align 4
  %v27 = alloca { i32, i32, i32 }, align 4
  %v28 = alloca [3 x i32], align 4
  %v29 = alloca [3 x i32], align 4
  %v30 = alloca { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, align 8
  %v31 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v32 = icmp ult i64 0, %v129
  br i1 %v32, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v33 = extractvalue { ptr, i64 } %v25, 0
  %v34 = getelementptr inbounds i32, ptr %v33, i64 0
  %v35 = load i32, ptr %v34, align 4
  %v36 = icmp ult i64 1, %v129
  br i1 %v36, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v37 = extractvalue { ptr, i64 } %v25, 0
  %v38 = getelementptr inbounds i32, ptr %v37, i64 1
  %v39 = load i32, ptr %v38, align 4
  %v40 = icmp ult i64 2, %v129
  br i1 %v40, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v41 = extractvalue { ptr, i64 } %v25, 0
  %v42 = getelementptr inbounds i32, ptr %v41, i64 2
  %v43 = load i32, ptr %v42, align 4
  %v44 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 0
  store i32 %v35, ptr %v44, align 4
  %v45 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 1
  store i32 %v39, ptr %v45, align 4
  %v46 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 2
  store i32 %v43, ptr %v46, align 4
  %v47 = load [3 x i32], ptr %v28, align 4
  %v48 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v49 = insertvalue { i32, [3 x i32] } %v48, [3 x i32] %v47, 1
  %v50 = extractvalue { i32, [3 x i32] } %v49, 0
  %v51 = extractvalue { i32, [3 x i32] } %v49, 1, 0
  %v52 = extractvalue { i32, [3 x i32] } %v49, 1, 1
  %v53 = extractvalue { i32, [3 x i32] } %v49, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v54 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v55 = extractvalue { i32, [3 x i32] } %v54, 0
  %v56 = extractvalue { i32, [3 x i32] } %v54, 1, 0
  %v57 = extractvalue { i32, [3 x i32] } %v54, 1, 1
  %v58 = extractvalue { i32, [3 x i32] } %v54, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v59 = phi i32 [ %v50, %bb4 ], [ %v55, %bb5 ]
  %v60 = phi i32 [ %v51, %bb4 ], [ %v56, %bb5 ]
  %v61 = phi i32 [ %v52, %bb4 ], [ %v57, %bb5 ]
  %v62 = phi i32 [ %v53, %bb4 ], [ %v58, %bb5 ]
  %v63 = insertvalue { i32, [3 x i32] } undef, i32 %v59, 0
  %v64 = insertvalue { i32, [3 x i32] } %v63, i32 %v60, 1, 0
  %v65 = insertvalue { i32, [3 x i32] } %v64, i32 %v61, 1, 1
  %v66 = insertvalue { i32, [3 x i32] } %v65, i32 %v62, 1, 2
  %v67 = extractvalue { i32, [3 x i32] } %v66, 0
  %v68 = zext i32 %v67 to i64
  %v69 = icmp eq i64 %v68, 0
  br i1 %v69, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v70 = icmp eq i64 %v68, 1
  br i1 %v70, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v71 = extractvalue { i32, [3 x i32] } %v66, 1
  store [3 x i32] %v71, ptr %v29, align 4
  %v72 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 0
  %v73 = load i32, ptr %v72, align 4
  %v74 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 1
  %v75 = load i32, ptr %v74, align 4
  %v76 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 2
  %v77 = load i32, ptr %v76, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v78 = phi i32 [ %v126, %bb9 ], [ %v73, %bb10 ]
  %v79 = phi i32 [ %v127, %bb9 ], [ %v75, %bb10 ]
  %v80 = phi i32 [ %v128, %bb9 ], [ %v77, %bb10 ]
  %v81 = mul i32 %v78, %v79
  %v82 = mul i32 %v81, %v80
  %v83 = mul i32 %v126, %v127
  %v84 = mul i32 %v83, %v128
  %v85 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v86 = phi i32 [ %v111, %bb21 ], [ %v138, %bb34 ]
  %v87 = icmp ult i32 %v86, %v82
  %v88 = xor i1 %v87, true
  br i1 %v88, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v89 = icmp eq i32 %v78, 0
  %v90 = xor i1 %v89, true
  br i1 %v90, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v91 = urem i32 %v86, %v78
  %v92 = icmp eq i32 %v78, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v94 = udiv i32 %v86, %v78
  %v95 = icmp eq i32 %v79, 0
  %v96 = xor i1 %v95, true
  br i1 %v96, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v97 = urem i32 %v94, %v79
  %v98 = mul i32 %v78, %v79
  %v99 = icmp eq i32 %v98, 0
  %v100 = xor i1 %v99, true
  br i1 %v100, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v101 = udiv i32 %v86, %v98
  %v102 = insertvalue { i32, i32, i32 } undef, i32 %v91, 0
  %v103 = insertvalue { i32, i32, i32 } %v102, i32 %v97, 1
  %v104 = insertvalue { i32, i32, i32 } %v103, i32 %v101, 2
  %v105 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v104, 0
  %v106 = extractvalue { { i32, i32, i32 } } %v105, 0
  %v107 = extractvalue { i32, i32, i32 } %v106, 0
  %v108 = extractvalue { i32, i32, i32 } %v106, 1
  %v109 = extractvalue { i32, i32, i32 } %v106, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_(ptr %v30, i32 %v107, i32 %v108, i32 %v109) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v111 = add i32 %v86, %v84
  %v112 = icmp ult i32 %v111, %v82
  %v113 = xor i1 %v112, true
  br i1 %v113, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v117 = insertvalue { i32, i32, i32 } undef, i32 %v31, 0
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 1
  %v119 = insertvalue { i32, i32, i32 } %v118, i32 %v116, 2
  store { i32, i32, i32 } %v119, ptr %v26, align 4
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v123 = insertvalue { i32, i32, i32 } undef, i32 %v120, 0
  %v124 = insertvalue { i32, i32, i32 } %v123, i32 %v121, 1
  %v125 = insertvalue { i32, i32, i32 } %v124, i32 %v122, 2
  store { i32, i32, i32 } %v125, ptr %v27, align 4
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v128 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v129 = extractvalue { ptr, i64 } %v25, 1
  %v130 = icmp uge i64 %v129, 3
  %v131 = xor i1 %v130, true
  br i1 %v131, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v132 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v133 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v134 = mul i32 %v132, %v126
  %v135 = add i32 %v85, %v134
  %v136 = mul i32 %v133, %v126
  %v137 = mul i32 %v136, %v127
  %v138 = add i32 %v135, %v137
  %v139 = bitcast ptr %v27 to ptr
  %v140 = bitcast ptr %v26 to ptr
  %v141 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } undef, ptr %v139, 0
  %v142 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v141, ptr %v140, 1
  %v143 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v142, ptr %v19, 2
  %v144 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v143, ptr %v20, 3
  %v145 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v144, ptr %v21, 4
  %v146 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v145, { ptr, i64 } %v23, 5
  %v147 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v146, { ptr, i64 } %v24, 6
  %v148 = insertvalue { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v147, { ptr, i64 } %v22, 7
  store { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v148, ptr %v30, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gemm_tiled_cuda_entry_21aa8599370d695c(ptr %v0, ptr %v1, ptr %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6, ptr %v7, i64 %v8, ptr %v9, i64 %v10) #0 {
entry:
  %v11 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v4, 1
  %v13 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v14 = insertvalue { ptr, i64 } %v13, i64 %v6, 1
  %v15 = insertvalue { ptr, i64 } undef, ptr %v7, 0
  %v16 = insertvalue { ptr, i64 } %v15, i64 %v8, 1
  %v17 = insertvalue { ptr, i64 } undef, ptr %v9, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 %v10, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v19 = phi ptr [ %v0, %entry ]
  %v20 = phi ptr [ %v1, %entry ]
  %v21 = phi ptr [ %v2, %entry ]
  %v22 = phi { ptr, i64 } [ %v12, %entry ]
  %v23 = phi { ptr, i64 } [ %v14, %entry ]
  %v24 = phi { ptr, i64 } [ %v16, %entry ]
  %v25 = phi { ptr, i64 } [ %v18, %entry ]
  %v26 = alloca { i32, i32, i32 }, align 4
  %v27 = alloca { i32, i32, i32 }, align 4
  %v28 = alloca [3 x i32], align 4
  %v29 = alloca [3 x i32], align 4
  %v30 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, align 8
  %v31 = addrspacecast ptr addrspace(3) @__shared_mem_13 to ptr
  %v32 = bitcast ptr %v31 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v33 = bitcast ptr %v32 to ptr
  %v34 = addrspacecast ptr addrspace(3) @__shared_mem_14 to ptr
  %v35 = bitcast ptr %v34 to ptr
  br label %bb2

bb2:                                              ; preds = %bb1
  %v36 = bitcast ptr %v35 to ptr
  %v37 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb25

bb3:                                              ; preds = %bb33
  %v38 = icmp ult i64 0, %v135
  br i1 %v38, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v39 = extractvalue { ptr, i64 } %v25, 0
  %v40 = getelementptr inbounds i32, ptr %v39, i64 0
  %v41 = load i32, ptr %v40, align 4
  %v42 = icmp ult i64 1, %v135
  br i1 %v42, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v43 = extractvalue { ptr, i64 } %v25, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 1
  %v45 = load i32, ptr %v44, align 4
  %v46 = icmp ult i64 2, %v135
  br i1 %v46, label %bb6, label %bb39

bb6:                                              ; preds = %bb5
  %v47 = extractvalue { ptr, i64 } %v25, 0
  %v48 = getelementptr inbounds i32, ptr %v47, i64 2
  %v49 = load i32, ptr %v48, align 4
  %v50 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 0
  store i32 %v41, ptr %v50, align 4
  %v51 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 1
  store i32 %v45, ptr %v51, align 4
  %v52 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 2
  store i32 %v49, ptr %v52, align 4
  %v53 = load [3 x i32], ptr %v28, align 4
  %v54 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v55 = insertvalue { i32, [3 x i32] } %v54, [3 x i32] %v53, 1
  %v56 = extractvalue { i32, [3 x i32] } %v55, 0
  %v57 = extractvalue { i32, [3 x i32] } %v55, 1, 0
  %v58 = extractvalue { i32, [3 x i32] } %v55, 1, 1
  %v59 = extractvalue { i32, [3 x i32] } %v55, 1, 2
  br label %bb8

bb7:                                              ; preds = %bb33
  %v60 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v61 = extractvalue { i32, [3 x i32] } %v60, 0
  %v62 = extractvalue { i32, [3 x i32] } %v60, 1, 0
  %v63 = extractvalue { i32, [3 x i32] } %v60, 1, 1
  %v64 = extractvalue { i32, [3 x i32] } %v60, 1, 2
  br label %bb8

bb8:                                              ; preds = %bb7, %bb6
  %v65 = phi i32 [ %v56, %bb6 ], [ %v61, %bb7 ]
  %v66 = phi i32 [ %v57, %bb6 ], [ %v62, %bb7 ]
  %v67 = phi i32 [ %v58, %bb6 ], [ %v63, %bb7 ]
  %v68 = phi i32 [ %v59, %bb6 ], [ %v64, %bb7 ]
  %v69 = insertvalue { i32, [3 x i32] } undef, i32 %v65, 0
  %v70 = insertvalue { i32, [3 x i32] } %v69, i32 %v66, 1, 0
  %v71 = insertvalue { i32, [3 x i32] } %v70, i32 %v67, 1, 1
  %v72 = insertvalue { i32, [3 x i32] } %v71, i32 %v68, 1, 2
  %v73 = extractvalue { i32, [3 x i32] } %v72, 0
  %v74 = zext i32 %v73 to i64
  %v75 = icmp eq i64 %v74, 0
  br i1 %v75, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  %v76 = icmp eq i64 %v74, 1
  br i1 %v76, label %bb12, label %bb10

bb10:                                             ; preds = %bb9
  unreachable

bb11:                                             ; preds = %bb8
  br label %bb13

bb12:                                             ; preds = %bb9
  %v77 = extractvalue { i32, [3 x i32] } %v72, 1
  store [3 x i32] %v77, ptr %v29, align 4
  %v78 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 0
  %v79 = load i32, ptr %v78, align 4
  %v80 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 1
  %v81 = load i32, ptr %v80, align 4
  %v82 = getelementptr inbounds [3 x i32], ptr %v29, i32 0, i64 2
  %v83 = load i32, ptr %v82, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  %v84 = phi i32 [ %v132, %bb11 ], [ %v79, %bb12 ]
  %v85 = phi i32 [ %v133, %bb11 ], [ %v81, %bb12 ]
  %v86 = phi i32 [ %v134, %bb11 ], [ %v83, %bb12 ]
  %v87 = mul i32 %v84, %v85
  %v88 = mul i32 %v87, %v86
  %v89 = mul i32 %v132, %v133
  %v90 = mul i32 %v89, %v134
  %v91 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb34

bb14:                                             ; preds = %bb36, %bb23
  %v92 = phi i32 [ %v117, %bb23 ], [ %v144, %bb36 ]
  %v93 = icmp ult i32 %v92, %v88
  %v94 = xor i1 %v93, true
  br i1 %v94, label %bb24, label %bb15

bb15:                                             ; preds = %bb14
  %v95 = icmp eq i32 %v84, 0
  %v96 = xor i1 %v95, true
  br i1 %v96, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v97 = urem i32 %v92, %v84
  %v98 = icmp eq i32 %v84, 0
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v100 = udiv i32 %v92, %v84
  %v101 = icmp eq i32 %v85, 0
  %v102 = xor i1 %v101, true
  br i1 %v102, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v103 = urem i32 %v100, %v85
  %v104 = mul i32 %v84, %v85
  %v105 = icmp eq i32 %v104, 0
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb19, label %bb43

bb19:                                             ; preds = %bb18
  %v107 = udiv i32 %v92, %v104
  %v108 = insertvalue { i32, i32, i32 } undef, i32 %v97, 0
  %v109 = insertvalue { i32, i32, i32 } %v108, i32 %v103, 1
  %v110 = insertvalue { i32, i32, i32 } %v109, i32 %v107, 2
  %v111 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v110, 0
  %v112 = extractvalue { { i32, i32, i32 } } %v111, 0
  %v113 = extractvalue { i32, i32, i32 } %v112, 0
  %v114 = extractvalue { i32, i32, i32 } %v112, 1
  %v115 = extractvalue { i32, i32, i32 } %v112, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_(ptr %v30, i32 %v113, i32 %v114, i32 %v115) #0
  br label %bb20

bb20:                                             ; preds = %bb19
  %v117 = add i32 %v92, %v90
  %v118 = icmp ult i32 %v117, %v88
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb22, label %bb21

bb21:                                             ; preds = %bb20
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb23

bb22:                                             ; preds = %bb20
  br label %bb23

bb23:                                             ; preds = %bb22, %bb21
  br label %bb14

bb24:                                             ; preds = %bb14
  ret void

bb25:                                             ; preds = %bb2
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v123 = insertvalue { i32, i32, i32 } undef, i32 %v37, 0
  %v124 = insertvalue { i32, i32, i32 } %v123, i32 %v121, 1
  %v125 = insertvalue { i32, i32, i32 } %v124, i32 %v122, 2
  store { i32, i32, i32 } %v125, ptr %v26, align 4
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v128 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v129 = insertvalue { i32, i32, i32 } undef, i32 %v126, 0
  %v130 = insertvalue { i32, i32, i32 } %v129, i32 %v127, 1
  %v131 = insertvalue { i32, i32, i32 } %v130, i32 %v128, 2
  store { i32, i32, i32 } %v131, ptr %v27, align 4
  %v132 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v133 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v134 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v135 = extractvalue { ptr, i64 } %v25, 1
  %v136 = icmp uge i64 %v135, 3
  %v137 = xor i1 %v136, true
  br i1 %v137, label %bb7, label %bb3

bb34:                                             ; preds = %bb13
  %v138 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v139 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb36

bb36:                                             ; preds = %bb35
  %v140 = mul i32 %v138, %v132
  %v141 = add i32 %v91, %v140
  %v142 = mul i32 %v139, %v132
  %v143 = mul i32 %v142, %v133
  %v144 = add i32 %v141, %v143
  %v145 = bitcast ptr %v27 to ptr
  %v146 = bitcast ptr %v26 to ptr
  %v147 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } undef, ptr %v145, 0
  %v148 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v147, ptr %v146, 1
  %v149 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v148, ptr %v19, 2
  %v150 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v149, ptr %v20, 3
  %v151 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v150, { ptr, i64 } %v23, 4
  %v152 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v151, ptr %v33, 5
  %v153 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v152, { ptr, i64 } %v24, 6
  %v154 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v153, ptr %v21, 7
  %v155 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v154, ptr %v36, 8
  %v156 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v155, { ptr, i64 } %v22, 9
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } } %v156, ptr %v30, align 8
  br label %bb14

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb5
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable

bb43:                                             ; preds = %bb18
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_add_cuda_entry_2a8e78d1ecd9fc94(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_copy_cuda_entry_ffa93d26528da195(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a90(ptr %v0, ptr %v1, ptr %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6, ptr %v7, i64 %v8) #0 {
entry:
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  %v13 = insertvalue { ptr, i64 } undef, ptr %v7, 0
  %v14 = insertvalue { ptr, i64 } %v13, i64 %v8, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v15 = phi ptr [ %v0, %entry ]
  %v16 = phi ptr [ %v1, %entry ]
  %v17 = phi ptr [ %v2, %entry ]
  %v18 = phi { ptr, i64 } [ %v10, %entry ]
  %v19 = phi { ptr, i64 } [ %v12, %entry ]
  %v20 = phi { ptr, i64 } [ %v14, %entry ]
  %v21 = alloca { i32, i32, i32 }, align 4
  %v22 = alloca { i32, i32, i32 }, align 4
  %v23 = alloca [3 x i32], align 4
  %v24 = alloca [3 x i32], align 4
  %v25 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, align 8
  %v26 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v27 = icmp ult i64 0, %v124
  br i1 %v27, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v28 = extractvalue { ptr, i64 } %v20, 0
  %v29 = getelementptr inbounds i32, ptr %v28, i64 0
  %v30 = load i32, ptr %v29, align 4
  %v31 = icmp ult i64 1, %v124
  br i1 %v31, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v32 = extractvalue { ptr, i64 } %v20, 0
  %v33 = getelementptr inbounds i32, ptr %v32, i64 1
  %v34 = load i32, ptr %v33, align 4
  %v35 = icmp ult i64 2, %v124
  br i1 %v35, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v36 = extractvalue { ptr, i64 } %v20, 0
  %v37 = getelementptr inbounds i32, ptr %v36, i64 2
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v23, i32 0, i64 0
  store i32 %v30, ptr %v39, align 4
  %v40 = getelementptr inbounds [3 x i32], ptr %v23, i32 0, i64 1
  store i32 %v34, ptr %v40, align 4
  %v41 = getelementptr inbounds [3 x i32], ptr %v23, i32 0, i64 2
  store i32 %v38, ptr %v41, align 4
  %v42 = load [3 x i32], ptr %v23, align 4
  %v43 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v44 = insertvalue { i32, [3 x i32] } %v43, [3 x i32] %v42, 1
  %v45 = extractvalue { i32, [3 x i32] } %v44, 0
  %v46 = extractvalue { i32, [3 x i32] } %v44, 1, 0
  %v47 = extractvalue { i32, [3 x i32] } %v44, 1, 1
  %v48 = extractvalue { i32, [3 x i32] } %v44, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v49 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v50 = extractvalue { i32, [3 x i32] } %v49, 0
  %v51 = extractvalue { i32, [3 x i32] } %v49, 1, 0
  %v52 = extractvalue { i32, [3 x i32] } %v49, 1, 1
  %v53 = extractvalue { i32, [3 x i32] } %v49, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = phi i32 [ %v47, %bb4 ], [ %v52, %bb5 ]
  %v57 = phi i32 [ %v48, %bb4 ], [ %v53, %bb5 ]
  %v58 = insertvalue { i32, [3 x i32] } undef, i32 %v54, 0
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 0
  %v60 = insertvalue { i32, [3 x i32] } %v59, i32 %v56, 1, 1
  %v61 = insertvalue { i32, [3 x i32] } %v60, i32 %v57, 1, 2
  %v62 = extractvalue { i32, [3 x i32] } %v61, 0
  %v63 = zext i32 %v62 to i64
  %v64 = icmp eq i64 %v63, 0
  br i1 %v64, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v65 = icmp eq i64 %v63, 1
  br i1 %v65, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v66 = extractvalue { i32, [3 x i32] } %v61, 1
  store [3 x i32] %v66, ptr %v24, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v24, i32 0, i64 0
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v24, i32 0, i64 1
  %v70 = load i32, ptr %v69, align 4
  %v71 = getelementptr inbounds [3 x i32], ptr %v24, i32 0, i64 2
  %v72 = load i32, ptr %v71, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v73 = phi i32 [ %v121, %bb9 ], [ %v68, %bb10 ]
  %v74 = phi i32 [ %v122, %bb9 ], [ %v70, %bb10 ]
  %v75 = phi i32 [ %v123, %bb9 ], [ %v72, %bb10 ]
  %v76 = mul i32 %v73, %v74
  %v77 = mul i32 %v76, %v75
  %v78 = mul i32 %v121, %v122
  %v79 = mul i32 %v78, %v123
  %v80 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v81 = phi i32 [ %v106, %bb21 ], [ %v133, %bb34 ]
  %v82 = icmp ult i32 %v81, %v77
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v84 = icmp eq i32 %v73, 0
  %v85 = xor i1 %v84, true
  br i1 %v85, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v86 = urem i32 %v81, %v73
  %v87 = icmp eq i32 %v73, 0
  %v88 = xor i1 %v87, true
  br i1 %v88, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v89 = udiv i32 %v81, %v73
  %v90 = icmp eq i32 %v74, 0
  %v91 = xor i1 %v90, true
  br i1 %v91, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v92 = urem i32 %v89, %v74
  %v93 = mul i32 %v73, %v74
  %v94 = icmp eq i32 %v93, 0
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v96 = udiv i32 %v81, %v93
  %v97 = insertvalue { i32, i32, i32 } undef, i32 %v86, 0
  %v98 = insertvalue { i32, i32, i32 } %v97, i32 %v92, 1
  %v99 = insertvalue { i32, i32, i32 } %v98, i32 %v96, 2
  %v100 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { { i32, i32, i32 } } %v100, 0
  %v102 = extractvalue { i32, i32, i32 } %v101, 0
  %v103 = extractvalue { i32, i32, i32 } %v101, 1
  %v104 = extractvalue { i32, i32, i32 } %v101, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_(ptr %v25, i32 %v102, i32 %v103, i32 %v104) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v106 = add i32 %v81, %v79
  %v107 = icmp ult i32 %v106, %v77
  %v108 = xor i1 %v107, true
  br i1 %v108, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v110 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v111 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v112 = insertvalue { i32, i32, i32 } undef, i32 %v26, 0
  %v113 = insertvalue { i32, i32, i32 } %v112, i32 %v110, 1
  %v114 = insertvalue { i32, i32, i32 } %v113, i32 %v111, 2
  store { i32, i32, i32 } %v114, ptr %v21, align 4
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v118 = insertvalue { i32, i32, i32 } undef, i32 %v115, 0
  %v119 = insertvalue { i32, i32, i32 } %v118, i32 %v116, 1
  %v120 = insertvalue { i32, i32, i32 } %v119, i32 %v117, 2
  store { i32, i32, i32 } %v120, ptr %v22, align 4
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v124 = extractvalue { ptr, i64 } %v20, 1
  %v125 = icmp uge i64 %v124, 3
  %v126 = xor i1 %v125, true
  br i1 %v126, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v128 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v129 = mul i32 %v127, %v121
  %v130 = add i32 %v80, %v129
  %v131 = mul i32 %v128, %v121
  %v132 = mul i32 %v131, %v122
  %v133 = add i32 %v130, %v132
  %v134 = bitcast ptr %v22 to ptr
  %v135 = bitcast ptr %v21 to ptr
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } undef, ptr %v134, 0
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v136, ptr %v135, 1
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v137, ptr %v16, 2
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v138, ptr %v17, 3
  %v140 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v139, { ptr, i64 } %v18, 4
  %v141 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v140, ptr %v15, 5
  %v142 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v141, { ptr, i64 } %v19, 6
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } } %v142, ptr %v25, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_div_cuda_entry_865343e0959a920e(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_mul_cuda_entry_239868a540f343ef(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @gpu_sub_cuda_entry_e94075e99138db0f(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_add_f32_cuda_entry_f78190141748e045(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_1 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_add_i32_cuda_entry_bef18bb3c5d9cef1(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_11 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_add_u32_cuda_entry_acb034c2382b2864(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_3 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_max_f32_cuda_entry_a05c26155a54d6e7(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_6 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_max_i32_cuda_entry_38e9e429508b9747(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_4 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_max_u32_cuda_entry_1f11ed5faf5641a7(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_5 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_min_f32_cuda_entry_acce11c934fa7efe(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca { i32, i32, i32 }, align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca [3 x i32], align 4
  %v21 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v22 = addrspacecast ptr addrspace(3) @__shared_mem_8 to ptr
  %v23 = bitcast ptr %v22 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v24 = bitcast ptr %v23 to ptr
  %v25 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v26 = icmp ult i64 0, %v123
  br i1 %v26, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v27 = extractvalue { ptr, i64 } %v16, 0
  %v28 = getelementptr inbounds i32, ptr %v27, i64 0
  %v29 = load i32, ptr %v28, align 4
  %v30 = icmp ult i64 1, %v123
  br i1 %v30, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v31 = extractvalue { ptr, i64 } %v16, 0
  %v32 = getelementptr inbounds i32, ptr %v31, i64 1
  %v33 = load i32, ptr %v32, align 4
  %v34 = icmp ult i64 2, %v123
  br i1 %v34, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v35 = extractvalue { ptr, i64 } %v16, 0
  %v36 = getelementptr inbounds i32, ptr %v35, i64 2
  %v37 = load i32, ptr %v36, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  store i32 %v29, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  store i32 %v33, ptr %v39, align 4
  %v40 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  store i32 %v37, ptr %v40, align 4
  %v41 = load [3 x i32], ptr %v19, align 4
  %v42 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v43 = insertvalue { i32, [3 x i32] } %v42, [3 x i32] %v41, 1
  %v44 = extractvalue { i32, [3 x i32] } %v43, 0
  %v45 = extractvalue { i32, [3 x i32] } %v43, 1, 0
  %v46 = extractvalue { i32, [3 x i32] } %v43, 1, 1
  %v47 = extractvalue { i32, [3 x i32] } %v43, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v48 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v49 = extractvalue { i32, [3 x i32] } %v48, 0
  %v50 = extractvalue { i32, [3 x i32] } %v48, 1, 0
  %v51 = extractvalue { i32, [3 x i32] } %v48, 1, 1
  %v52 = extractvalue { i32, [3 x i32] } %v48, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = phi i32 [ %v47, %bb5 ], [ %v52, %bb6 ]
  %v57 = insertvalue { i32, [3 x i32] } undef, i32 %v53, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 0
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 1
  %v60 = insertvalue { i32, [3 x i32] } %v59, i32 %v56, 1, 2
  %v61 = extractvalue { i32, [3 x i32] } %v60, 0
  %v62 = zext i32 %v61 to i64
  %v63 = icmp eq i64 %v62, 0
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v64 = icmp eq i64 %v62, 1
  br i1 %v64, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v65 = extractvalue { i32, [3 x i32] } %v60, 1
  store [3 x i32] %v65, ptr %v20, align 4
  %v66 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 0
  %v67 = load i32, ptr %v66, align 4
  %v68 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 1
  %v69 = load i32, ptr %v68, align 4
  %v70 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 2
  %v71 = load i32, ptr %v70, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v72 = phi i32 [ %v120, %bb10 ], [ %v67, %bb11 ]
  %v73 = phi i32 [ %v121, %bb10 ], [ %v69, %bb11 ]
  %v74 = phi i32 [ %v122, %bb10 ], [ %v71, %bb11 ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v80 = phi i32 [ %v105, %bb22 ], [ %v132, %bb35 ]
  %v81 = icmp ult i32 %v80, %v76
  %v82 = xor i1 %v81, true
  br i1 %v82, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v83 = icmp eq i32 %v72, 0
  %v84 = xor i1 %v83, true
  br i1 %v84, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v85 = urem i32 %v80, %v72
  %v86 = icmp eq i32 %v72, 0
  %v87 = xor i1 %v86, true
  br i1 %v87, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v88 = udiv i32 %v80, %v72
  %v89 = icmp eq i32 %v73, 0
  %v90 = xor i1 %v89, true
  br i1 %v90, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v91 = urem i32 %v88, %v73
  %v92 = mul i32 %v72, %v73
  %v93 = icmp eq i32 %v92, 0
  %v94 = xor i1 %v93, true
  br i1 %v94, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v95 = udiv i32 %v80, %v92
  %v96 = insertvalue { i32, i32, i32 } undef, i32 %v85, 0
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v91, 1
  %v98 = insertvalue { i32, i32, i32 } %v97, i32 %v95, 2
  %v99 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v98, 0
  %v100 = extractvalue { { i32, i32, i32 } } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v100, 0
  %v102 = extractvalue { i32, i32, i32 } %v100, 1
  %v103 = extractvalue { i32, i32, i32 } %v100, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_(ptr %v21, i32 %v101, i32 %v102, i32 %v103) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v105 = add i32 %v80, %v78
  %v106 = icmp ult i32 %v105, %v76
  %v107 = xor i1 %v106, true
  br i1 %v107, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v111 = insertvalue { i32, i32, i32 } undef, i32 %v25, 0
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 1
  %v113 = insertvalue { i32, i32, i32 } %v112, i32 %v110, 2
  store { i32, i32, i32 } %v113, ptr %v17, align 4
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v117 = insertvalue { i32, i32, i32 } undef, i32 %v114, 0
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 1
  %v119 = insertvalue { i32, i32, i32 } %v118, i32 %v116, 2
  store { i32, i32, i32 } %v119, ptr %v18, align 4
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v123 = extractvalue { ptr, i64 } %v16, 1
  %v124 = icmp uge i64 %v123, 3
  %v125 = xor i1 %v124, true
  br i1 %v125, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v128 = mul i32 %v126, %v120
  %v129 = add i32 %v79, %v128
  %v130 = mul i32 %v127, %v120
  %v131 = mul i32 %v130, %v121
  %v132 = add i32 %v129, %v131
  %v133 = bitcast ptr %v18 to ptr
  %v134 = bitcast ptr %v17 to ptr
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v133, 0
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v134, 1
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v24, 2
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, ptr %v13, 3
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v14, 4
  %v140 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, { ptr, i64 } %v15, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v140, ptr %v21, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_min_i32_cuda_entry_df8859089b3c2372(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca { i32, i32, i32 }, align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca [3 x i32], align 4
  %v21 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v22 = addrspacecast ptr addrspace(3) @__shared_mem_12 to ptr
  %v23 = bitcast ptr %v22 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v24 = bitcast ptr %v23 to ptr
  %v25 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v26 = icmp ult i64 0, %v123
  br i1 %v26, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v27 = extractvalue { ptr, i64 } %v16, 0
  %v28 = getelementptr inbounds i32, ptr %v27, i64 0
  %v29 = load i32, ptr %v28, align 4
  %v30 = icmp ult i64 1, %v123
  br i1 %v30, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v31 = extractvalue { ptr, i64 } %v16, 0
  %v32 = getelementptr inbounds i32, ptr %v31, i64 1
  %v33 = load i32, ptr %v32, align 4
  %v34 = icmp ult i64 2, %v123
  br i1 %v34, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v35 = extractvalue { ptr, i64 } %v16, 0
  %v36 = getelementptr inbounds i32, ptr %v35, i64 2
  %v37 = load i32, ptr %v36, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  store i32 %v29, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  store i32 %v33, ptr %v39, align 4
  %v40 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  store i32 %v37, ptr %v40, align 4
  %v41 = load [3 x i32], ptr %v19, align 4
  %v42 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v43 = insertvalue { i32, [3 x i32] } %v42, [3 x i32] %v41, 1
  %v44 = extractvalue { i32, [3 x i32] } %v43, 0
  %v45 = extractvalue { i32, [3 x i32] } %v43, 1, 0
  %v46 = extractvalue { i32, [3 x i32] } %v43, 1, 1
  %v47 = extractvalue { i32, [3 x i32] } %v43, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v48 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v49 = extractvalue { i32, [3 x i32] } %v48, 0
  %v50 = extractvalue { i32, [3 x i32] } %v48, 1, 0
  %v51 = extractvalue { i32, [3 x i32] } %v48, 1, 1
  %v52 = extractvalue { i32, [3 x i32] } %v48, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = phi i32 [ %v47, %bb5 ], [ %v52, %bb6 ]
  %v57 = insertvalue { i32, [3 x i32] } undef, i32 %v53, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 0
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 1
  %v60 = insertvalue { i32, [3 x i32] } %v59, i32 %v56, 1, 2
  %v61 = extractvalue { i32, [3 x i32] } %v60, 0
  %v62 = zext i32 %v61 to i64
  %v63 = icmp eq i64 %v62, 0
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v64 = icmp eq i64 %v62, 1
  br i1 %v64, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v65 = extractvalue { i32, [3 x i32] } %v60, 1
  store [3 x i32] %v65, ptr %v20, align 4
  %v66 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 0
  %v67 = load i32, ptr %v66, align 4
  %v68 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 1
  %v69 = load i32, ptr %v68, align 4
  %v70 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 2
  %v71 = load i32, ptr %v70, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v72 = phi i32 [ %v120, %bb10 ], [ %v67, %bb11 ]
  %v73 = phi i32 [ %v121, %bb10 ], [ %v69, %bb11 ]
  %v74 = phi i32 [ %v122, %bb10 ], [ %v71, %bb11 ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v80 = phi i32 [ %v105, %bb22 ], [ %v132, %bb35 ]
  %v81 = icmp ult i32 %v80, %v76
  %v82 = xor i1 %v81, true
  br i1 %v82, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v83 = icmp eq i32 %v72, 0
  %v84 = xor i1 %v83, true
  br i1 %v84, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v85 = urem i32 %v80, %v72
  %v86 = icmp eq i32 %v72, 0
  %v87 = xor i1 %v86, true
  br i1 %v87, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v88 = udiv i32 %v80, %v72
  %v89 = icmp eq i32 %v73, 0
  %v90 = xor i1 %v89, true
  br i1 %v90, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v91 = urem i32 %v88, %v73
  %v92 = mul i32 %v72, %v73
  %v93 = icmp eq i32 %v92, 0
  %v94 = xor i1 %v93, true
  br i1 %v94, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v95 = udiv i32 %v80, %v92
  %v96 = insertvalue { i32, i32, i32 } undef, i32 %v85, 0
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v91, 1
  %v98 = insertvalue { i32, i32, i32 } %v97, i32 %v95, 2
  %v99 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v98, 0
  %v100 = extractvalue { { i32, i32, i32 } } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v100, 0
  %v102 = extractvalue { i32, i32, i32 } %v100, 1
  %v103 = extractvalue { i32, i32, i32 } %v100, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_(ptr %v21, i32 %v101, i32 %v102, i32 %v103) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v105 = add i32 %v80, %v78
  %v106 = icmp ult i32 %v105, %v76
  %v107 = xor i1 %v106, true
  br i1 %v107, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v111 = insertvalue { i32, i32, i32 } undef, i32 %v25, 0
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 1
  %v113 = insertvalue { i32, i32, i32 } %v112, i32 %v110, 2
  store { i32, i32, i32 } %v113, ptr %v17, align 4
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v117 = insertvalue { i32, i32, i32 } undef, i32 %v114, 0
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 1
  %v119 = insertvalue { i32, i32, i32 } %v118, i32 %v116, 2
  store { i32, i32, i32 } %v119, ptr %v18, align 4
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v123 = extractvalue { ptr, i64 } %v16, 1
  %v124 = icmp uge i64 %v123, 3
  %v125 = xor i1 %v124, true
  br i1 %v125, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v128 = mul i32 %v126, %v120
  %v129 = add i32 %v79, %v128
  %v130 = mul i32 %v127, %v120
  %v131 = mul i32 %v130, %v121
  %v132 = add i32 %v129, %v131
  %v133 = bitcast ptr %v18 to ptr
  %v134 = bitcast ptr %v17 to ptr
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v133, 0
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v134, 1
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v24, 2
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, ptr %v13, 3
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v14, 4
  %v140 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, { ptr, i64 } %v15, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v140, ptr %v21, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_min_u32_cuda_entry_7719dff2e2bb523e(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca { i32, i32, i32 }, align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca [3 x i32], align 4
  %v21 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v22 = addrspacecast ptr addrspace(3) @__shared_mem_0 to ptr
  %v23 = bitcast ptr %v22 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v24 = bitcast ptr %v23 to ptr
  %v25 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v26 = icmp ult i64 0, %v123
  br i1 %v26, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v27 = extractvalue { ptr, i64 } %v16, 0
  %v28 = getelementptr inbounds i32, ptr %v27, i64 0
  %v29 = load i32, ptr %v28, align 4
  %v30 = icmp ult i64 1, %v123
  br i1 %v30, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v31 = extractvalue { ptr, i64 } %v16, 0
  %v32 = getelementptr inbounds i32, ptr %v31, i64 1
  %v33 = load i32, ptr %v32, align 4
  %v34 = icmp ult i64 2, %v123
  br i1 %v34, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v35 = extractvalue { ptr, i64 } %v16, 0
  %v36 = getelementptr inbounds i32, ptr %v35, i64 2
  %v37 = load i32, ptr %v36, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  store i32 %v29, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  store i32 %v33, ptr %v39, align 4
  %v40 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  store i32 %v37, ptr %v40, align 4
  %v41 = load [3 x i32], ptr %v19, align 4
  %v42 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v43 = insertvalue { i32, [3 x i32] } %v42, [3 x i32] %v41, 1
  %v44 = extractvalue { i32, [3 x i32] } %v43, 0
  %v45 = extractvalue { i32, [3 x i32] } %v43, 1, 0
  %v46 = extractvalue { i32, [3 x i32] } %v43, 1, 1
  %v47 = extractvalue { i32, [3 x i32] } %v43, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v48 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v49 = extractvalue { i32, [3 x i32] } %v48, 0
  %v50 = extractvalue { i32, [3 x i32] } %v48, 1, 0
  %v51 = extractvalue { i32, [3 x i32] } %v48, 1, 1
  %v52 = extractvalue { i32, [3 x i32] } %v48, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = phi i32 [ %v47, %bb5 ], [ %v52, %bb6 ]
  %v57 = insertvalue { i32, [3 x i32] } undef, i32 %v53, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 0
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 1
  %v60 = insertvalue { i32, [3 x i32] } %v59, i32 %v56, 1, 2
  %v61 = extractvalue { i32, [3 x i32] } %v60, 0
  %v62 = zext i32 %v61 to i64
  %v63 = icmp eq i64 %v62, 0
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v64 = icmp eq i64 %v62, 1
  br i1 %v64, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v65 = extractvalue { i32, [3 x i32] } %v60, 1
  store [3 x i32] %v65, ptr %v20, align 4
  %v66 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 0
  %v67 = load i32, ptr %v66, align 4
  %v68 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 1
  %v69 = load i32, ptr %v68, align 4
  %v70 = getelementptr inbounds [3 x i32], ptr %v20, i32 0, i64 2
  %v71 = load i32, ptr %v70, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v72 = phi i32 [ %v120, %bb10 ], [ %v67, %bb11 ]
  %v73 = phi i32 [ %v121, %bb10 ], [ %v69, %bb11 ]
  %v74 = phi i32 [ %v122, %bb10 ], [ %v71, %bb11 ]
  %v75 = mul i32 %v72, %v73
  %v76 = mul i32 %v75, %v74
  %v77 = mul i32 %v120, %v121
  %v78 = mul i32 %v77, %v122
  %v79 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v80 = phi i32 [ %v105, %bb22 ], [ %v132, %bb35 ]
  %v81 = icmp ult i32 %v80, %v76
  %v82 = xor i1 %v81, true
  br i1 %v82, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v83 = icmp eq i32 %v72, 0
  %v84 = xor i1 %v83, true
  br i1 %v84, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v85 = urem i32 %v80, %v72
  %v86 = icmp eq i32 %v72, 0
  %v87 = xor i1 %v86, true
  br i1 %v87, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v88 = udiv i32 %v80, %v72
  %v89 = icmp eq i32 %v73, 0
  %v90 = xor i1 %v89, true
  br i1 %v90, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v91 = urem i32 %v88, %v73
  %v92 = mul i32 %v72, %v73
  %v93 = icmp eq i32 %v92, 0
  %v94 = xor i1 %v93, true
  br i1 %v94, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v95 = udiv i32 %v80, %v92
  %v96 = insertvalue { i32, i32, i32 } undef, i32 %v85, 0
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v91, 1
  %v98 = insertvalue { i32, i32, i32 } %v97, i32 %v95, 2
  %v99 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v98, 0
  %v100 = extractvalue { { i32, i32, i32 } } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v100, 0
  %v102 = extractvalue { i32, i32, i32 } %v100, 1
  %v103 = extractvalue { i32, i32, i32 } %v100, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_(ptr %v21, i32 %v101, i32 %v102, i32 %v103) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v105 = add i32 %v80, %v78
  %v106 = icmp ult i32 %v105, %v76
  %v107 = xor i1 %v106, true
  br i1 %v107, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v111 = insertvalue { i32, i32, i32 } undef, i32 %v25, 0
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 1
  %v113 = insertvalue { i32, i32, i32 } %v112, i32 %v110, 2
  store { i32, i32, i32 } %v113, ptr %v17, align 4
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v117 = insertvalue { i32, i32, i32 } undef, i32 %v114, 0
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 1
  %v119 = insertvalue { i32, i32, i32 } %v118, i32 %v116, 2
  store { i32, i32, i32 } %v119, ptr %v18, align 4
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v123 = extractvalue { ptr, i64 } %v16, 1
  %v124 = icmp uge i64 %v123, 3
  %v125 = xor i1 %v124, true
  br i1 %v125, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v128 = mul i32 %v126, %v120
  %v129 = add i32 %v79, %v128
  %v130 = mul i32 %v127, %v120
  %v131 = mul i32 %v130, %v121
  %v132 = add i32 %v129, %v131
  %v133 = bitcast ptr %v18 to ptr
  %v134 = bitcast ptr %v17 to ptr
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v133, 0
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v134, 1
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v24, 2
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, ptr %v13, 3
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v14, 4
  %v140 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, { ptr, i64 } %v15, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v140, ptr %v21, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_mul_f32_cuda_entry_a95c9f8793f56034(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_2 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_mul_i32_cuda_entry_9147a409e1cd0ef7(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_10 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_mul_u32_cuda_entry_9385d3dbc4636956(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_7 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @reduce_sq_norm_cuda_entry_0d630c0411aeeebb(ptr %v0, ptr %v1, i64 %v2, ptr %v3, i64 %v4, ptr %v5, i64 %v6) #0 {
entry:
  %v7 = insertvalue { ptr, i64 } undef, ptr %v1, 0
  %v8 = insertvalue { ptr, i64 } %v7, i64 %v2, 1
  %v9 = insertvalue { ptr, i64 } undef, ptr %v3, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 %v4, 1
  %v11 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v12 = insertvalue { ptr, i64 } %v11, i64 %v6, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v13 = phi ptr [ %v0, %entry ]
  %v14 = phi { ptr, i64 } [ %v8, %entry ]
  %v15 = phi { ptr, i64 } [ %v10, %entry ]
  %v16 = phi { ptr, i64 } [ %v12, %entry ]
  %v17 = alloca { i32, i32, i32 }, align 4
  %v18 = alloca [3 x i32], align 4
  %v19 = alloca [3 x i32], align 4
  %v20 = alloca { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v21 = addrspacecast ptr addrspace(3) @__shared_mem_9 to ptr
  %v22 = bitcast ptr %v21 to ptr
  br label %bb1

bb1:                                              ; preds = %bb0
  %v23 = bitcast ptr %v22 to ptr
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb24

bb2:                                              ; preds = %bb32
  %v25 = icmp ult i64 0, %v119
  br i1 %v25, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v26 = extractvalue { ptr, i64 } %v16, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v119
  br i1 %v29, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v30 = extractvalue { ptr, i64 } %v16, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v119
  br i1 %v33, label %bb5, label %bb38

bb5:                                              ; preds = %bb4
  %v34 = extractvalue { ptr, i64 } %v16, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v18, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v18, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb7

bb6:                                              ; preds = %bb32
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb7

bb7:                                              ; preds = %bb6, %bb5
  %v52 = phi i32 [ %v43, %bb5 ], [ %v48, %bb6 ]
  %v53 = phi i32 [ %v44, %bb5 ], [ %v49, %bb6 ]
  %v54 = phi i32 [ %v45, %bb5 ], [ %v50, %bb6 ]
  %v55 = phi i32 [ %v46, %bb5 ], [ %v51, %bb6 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb11, label %bb9

bb9:                                              ; preds = %bb8
  unreachable

bb10:                                             ; preds = %bb7
  br label %bb12

bb11:                                             ; preds = %bb8
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v19, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v19, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb12

bb12:                                             ; preds = %bb11, %bb10
  %v71 = phi i32 [ %v116, %bb10 ], [ %v66, %bb11 ]
  %v72 = phi i32 [ %v117, %bb10 ], [ %v68, %bb11 ]
  %v73 = phi i32 [ %v118, %bb10 ], [ %v70, %bb11 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v116, %v117
  %v77 = mul i32 %v76, %v118
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb33

bb13:                                             ; preds = %bb35, %bb22
  %v79 = phi i32 [ %v104, %bb22 ], [ %v128, %bb35 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb23, label %bb14

bb14:                                             ; preds = %bb13
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb18, label %bb42

bb18:                                             ; preds = %bb17
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_(ptr %v20, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb19

bb19:                                             ; preds = %bb18
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb21, label %bb20

bb20:                                             ; preds = %bb19
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb22

bb21:                                             ; preds = %bb19
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  br label %bb13

bb23:                                             ; preds = %bb13
  ret void

bb24:                                             ; preds = %bb1
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v17, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v116 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v117 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v118 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb32

bb32:                                             ; preds = %bb31
  %v119 = extractvalue { ptr, i64 } %v16, 1
  %v120 = icmp uge i64 %v119, 3
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb6, label %bb2

bb33:                                             ; preds = %bb12
  %v122 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v123 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb35

bb35:                                             ; preds = %bb34
  %v124 = mul i32 %v122, %v116
  %v125 = add i32 %v78, %v124
  %v126 = mul i32 %v123, %v116
  %v127 = mul i32 %v126, %v117
  %v128 = add i32 %v125, %v127
  %v129 = bitcast ptr %v17 to ptr
  %v130 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v129, 0
  %v131 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v130, ptr %v23, 1
  %v132 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v131, ptr %v13, 2
  %v133 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v132, { ptr, i64 } %v14, 3
  %v134 = insertvalue { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v133, { ptr, i64 } %v15, 4
  store { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v20, align 8
  br label %bb13

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb42:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define ptx_kernel void @repeat_cuda_entry_136129c3b46edf0e(ptr %v0, ptr %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7) #0 {
entry:
  %v8 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v9 = insertvalue { ptr, i64 } %v8, i64 %v3, 1
  %v10 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v5, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v14 = phi ptr [ %v0, %entry ]
  %v15 = phi ptr [ %v1, %entry ]
  %v16 = phi { ptr, i64 } [ %v9, %entry ]
  %v17 = phi { ptr, i64 } [ %v11, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = alloca { i32, i32, i32 }, align 4
  %v20 = alloca { i32, i32, i32 }, align 4
  %v21 = alloca [3 x i32], align 4
  %v22 = alloca [3 x i32], align 4
  %v23 = alloca { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, align 8
  %v24 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23

bb1:                                              ; preds = %bb31
  %v25 = icmp ult i64 0, %v122
  br i1 %v25, label %bb2, label %bb35

bb2:                                              ; preds = %bb1
  %v26 = extractvalue { ptr, i64 } %v18, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 0
  %v28 = load i32, ptr %v27, align 4
  %v29 = icmp ult i64 1, %v122
  br i1 %v29, label %bb3, label %bb36

bb3:                                              ; preds = %bb2
  %v30 = extractvalue { ptr, i64 } %v18, 0
  %v31 = getelementptr inbounds i32, ptr %v30, i64 1
  %v32 = load i32, ptr %v31, align 4
  %v33 = icmp ult i64 2, %v122
  br i1 %v33, label %bb4, label %bb37

bb4:                                              ; preds = %bb3
  %v34 = extractvalue { ptr, i64 } %v18, 0
  %v35 = getelementptr inbounds i32, ptr %v34, i64 2
  %v36 = load i32, ptr %v35, align 4
  %v37 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 0
  store i32 %v28, ptr %v37, align 4
  %v38 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 1
  store i32 %v32, ptr %v38, align 4
  %v39 = getelementptr inbounds [3 x i32], ptr %v21, i32 0, i64 2
  store i32 %v36, ptr %v39, align 4
  %v40 = load [3 x i32], ptr %v21, align 4
  %v41 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v42 = insertvalue { i32, [3 x i32] } %v41, [3 x i32] %v40, 1
  %v43 = extractvalue { i32, [3 x i32] } %v42, 0
  %v44 = extractvalue { i32, [3 x i32] } %v42, 1, 0
  %v45 = extractvalue { i32, [3 x i32] } %v42, 1, 1
  %v46 = extractvalue { i32, [3 x i32] } %v42, 1, 2
  br label %bb6

bb5:                                              ; preds = %bb31
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v48 = extractvalue { i32, [3 x i32] } %v47, 0
  %v49 = extractvalue { i32, [3 x i32] } %v47, 1, 0
  %v50 = extractvalue { i32, [3 x i32] } %v47, 1, 1
  %v51 = extractvalue { i32, [3 x i32] } %v47, 1, 2
  br label %bb6

bb6:                                              ; preds = %bb5, %bb4
  %v52 = phi i32 [ %v43, %bb4 ], [ %v48, %bb5 ]
  %v53 = phi i32 [ %v44, %bb4 ], [ %v49, %bb5 ]
  %v54 = phi i32 [ %v45, %bb4 ], [ %v50, %bb5 ]
  %v55 = phi i32 [ %v46, %bb4 ], [ %v51, %bb5 ]
  %v56 = insertvalue { i32, [3 x i32] } undef, i32 %v52, 0
  %v57 = insertvalue { i32, [3 x i32] } %v56, i32 %v53, 1, 0
  %v58 = insertvalue { i32, [3 x i32] } %v57, i32 %v54, 1, 1
  %v59 = insertvalue { i32, [3 x i32] } %v58, i32 %v55, 1, 2
  %v60 = extractvalue { i32, [3 x i32] } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb9, label %bb7

bb7:                                              ; preds = %bb6
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb10, label %bb8

bb8:                                              ; preds = %bb7
  unreachable

bb9:                                              ; preds = %bb6
  br label %bb11

bb10:                                             ; preds = %bb7
  %v64 = extractvalue { i32, [3 x i32] } %v59, 1
  store [3 x i32] %v64, ptr %v22, align 4
  %v65 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 0
  %v66 = load i32, ptr %v65, align 4
  %v67 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 1
  %v68 = load i32, ptr %v67, align 4
  %v69 = getelementptr inbounds [3 x i32], ptr %v22, i32 0, i64 2
  %v70 = load i32, ptr %v69, align 4
  br label %bb11

bb11:                                             ; preds = %bb10, %bb9
  %v71 = phi i32 [ %v119, %bb9 ], [ %v66, %bb10 ]
  %v72 = phi i32 [ %v120, %bb9 ], [ %v68, %bb10 ]
  %v73 = phi i32 [ %v121, %bb9 ], [ %v70, %bb10 ]
  %v74 = mul i32 %v71, %v72
  %v75 = mul i32 %v74, %v73
  %v76 = mul i32 %v119, %v120
  %v77 = mul i32 %v76, %v121
  %v78 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32

bb12:                                             ; preds = %bb34, %bb21
  %v79 = phi i32 [ %v104, %bb21 ], [ %v131, %bb34 ]
  %v80 = icmp ult i32 %v79, %v75
  %v81 = xor i1 %v80, true
  br i1 %v81, label %bb22, label %bb13

bb13:                                             ; preds = %bb12
  %v82 = icmp eq i32 %v71, 0
  %v83 = xor i1 %v82, true
  br i1 %v83, label %bb14, label %bb38

bb14:                                             ; preds = %bb13
  %v84 = urem i32 %v79, %v71
  %v85 = icmp eq i32 %v71, 0
  %v86 = xor i1 %v85, true
  br i1 %v86, label %bb15, label %bb39

bb15:                                             ; preds = %bb14
  %v87 = udiv i32 %v79, %v71
  %v88 = icmp eq i32 %v72, 0
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb16, label %bb40

bb16:                                             ; preds = %bb15
  %v90 = urem i32 %v87, %v72
  %v91 = mul i32 %v71, %v72
  %v92 = icmp eq i32 %v91, 0
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb17, label %bb41

bb17:                                             ; preds = %bb16
  %v94 = udiv i32 %v79, %v91
  %v95 = insertvalue { i32, i32, i32 } undef, i32 %v84, 0
  %v96 = insertvalue { i32, i32, i32 } %v95, i32 %v90, 1
  %v97 = insertvalue { i32, i32, i32 } %v96, i32 %v94, 2
  %v98 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v97, 0
  %v99 = extractvalue { { i32, i32, i32 } } %v98, 0
  %v100 = extractvalue { i32, i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32, i32 } %v99, 1
  %v102 = extractvalue { i32, i32, i32 } %v99, 2
  call void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_(ptr %v23, i32 %v100, i32 %v101, i32 %v102) #0
  br label %bb18

bb18:                                             ; preds = %bb17
  %v104 = add i32 %v79, %v77
  %v105 = icmp ult i32 %v104, %v75
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb20, label %bb19

bb19:                                             ; preds = %bb18
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21

bb20:                                             ; preds = %bb18
  br label %bb21

bb21:                                             ; preds = %bb20, %bb19
  br label %bb12

bb22:                                             ; preds = %bb12
  ret void

bb23:                                             ; preds = %bb0
  %v108 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24

bb24:                                             ; preds = %bb23
  %v109 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25

bb25:                                             ; preds = %bb24
  %v110 = insertvalue { i32, i32, i32 } undef, i32 %v24, 0
  %v111 = insertvalue { i32, i32, i32 } %v110, i32 %v108, 1
  %v112 = insertvalue { i32, i32, i32 } %v111, i32 %v109, 2
  store { i32, i32, i32 } %v112, ptr %v19, align 4
  %v113 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26

bb26:                                             ; preds = %bb25
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27

bb27:                                             ; preds = %bb26
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28

bb28:                                             ; preds = %bb27
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v113, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v20, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29

bb29:                                             ; preds = %bb28
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30

bb30:                                             ; preds = %bb29
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31

bb31:                                             ; preds = %bb30
  %v122 = extractvalue { ptr, i64 } %v18, 1
  %v123 = icmp uge i64 %v122, 3
  %v124 = xor i1 %v123, true
  br i1 %v124, label %bb5, label %bb1

bb32:                                             ; preds = %bb11
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33

bb33:                                             ; preds = %bb32
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34

bb34:                                             ; preds = %bb33
  %v127 = mul i32 %v125, %v119
  %v128 = add i32 %v78, %v127
  %v129 = mul i32 %v126, %v119
  %v130 = mul i32 %v129, %v120
  %v131 = add i32 %v128, %v130
  %v132 = bitcast ptr %v20 to ptr
  %v133 = bitcast ptr %v19 to ptr
  %v134 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } undef, ptr %v132, 0
  %v135 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v134, ptr %v133, 1
  %v136 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v135, ptr %v14, 2
  %v137 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v136, ptr %v15, 3
  %v138 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v137, { ptr, i64 } %v16, 4
  %v139 = insertvalue { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v138, { ptr, i64 } %v17, 5
  store { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } } %v139, ptr %v23, align 8
  br label %bb12

bb35:                                             ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb36:                                             ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb37:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb38:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb39:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb40:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb41:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6repeat83cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_repeat_cuda_entry_136129c3b46edf0e0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  %v11 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v17 = load i32, ptr %v16, align 4
  %v18 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v19 = load ptr, ptr %v18, align 8
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 0
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 1
  %v23 = load i32, ptr %v22, align 4
  %v24 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 2
  %v25 = load i32, ptr %v24, align 4
  %v26 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v27 = extractvalue { i32, i1 } %v26, 1
  %v28 = xor i1 %v27, true
  br i1 %v28, label %bb5, label %bb12

bb1:                                              ; preds = %bb10
  br label %bb4

bb2:                                              ; preds = %bb10
  %v29 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v30 = load ptr, ptr %v29, align 8
  %v31 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v30, i32 %v102) #0
  store { i32, i32, i32, i32 } %v31, ptr %v10, align 4
  br label %bb3

bb3:                                              ; preds = %bb2
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v35 = load i32, ptr %v34, align 4
  %v36 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v37 = load i32, ptr %v36, align 4
  %v38 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v39 = load i32, ptr %v38, align 4
  %v40 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v41 = load i32, ptr %v40, align 4
  %v42 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v33, i32 0, i32 4
  %v43 = load i32, ptr %v42, align 4
  %v44 = mul i32 %v35, %v43
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v33, i32 0, i32 5
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v37, %v46
  %v48 = add i32 %v44, %v47
  %v49 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v33, i32 0, i32 6
  %v50 = load i32, ptr %v49, align 4
  %v51 = mul i32 %v39, %v50
  %v52 = add i32 %v48, %v51
  %v53 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v33, i32 0, i32 7
  %v54 = load i32, ptr %v53, align 4
  %v55 = mul i32 %v41, %v54
  %v56 = add i32 %v52, %v55
  %v57 = zext i32 %v56 to i64
  %v58 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v59 = load ptr, ptr %v58, align 8
  %v60 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 0
  %v61 = load i32, ptr %v60, align 4
  %v62 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 1
  %v63 = load i32, ptr %v62, align 4
  %v64 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 2
  %v65 = load i32, ptr %v64, align 4
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 3
  %v67 = load i32, ptr %v66, align 4
  %v68 = insertvalue { i32, i32, i32, i32 } undef, i32 %v61, 0
  %v69 = insertvalue { i32, i32, i32, i32 } %v68, i32 %v63, 1
  %v70 = insertvalue { i32, i32, i32, i32 } %v69, i32 %v65, 2
  %v71 = insertvalue { i32, i32, i32, i32 } %v70, i32 %v67, 3
  %v72 = load { i32, i32, i32, i32 }, ptr %v10, align 4
  %v73 = extractvalue { i32, i32, i32, i32 } %v72, 0
  %v74 = extractvalue { i32, i32, i32, i32 } %v72, 1
  %v75 = extractvalue { i32, i32, i32, i32 } %v72, 2
  %v76 = extractvalue { i32, i32, i32, i32 } %v72, 3
  %v77 = extractvalue { i32, i32, i32, i32 } %v71, 0
  %v78 = extractvalue { i32, i32, i32, i32 } %v71, 1
  %v79 = extractvalue { i32, i32, i32, i32 } %v71, 2
  %v80 = extractvalue { i32, i32, i32, i32 } %v71, 3
  %v81 = call { i32, i32, i32, i32 } @_glamx__UVec4_as_std__ops__Rem___rem(i32 %v73, i32 %v74, i32 %v75, i32 %v76, i32 %v77, i32 %v78, i32 %v79, i32 %v80) #0
  store { i32, i32, i32, i32 } %v81, ptr %v11, align 4
  br label %bb11

bb4:                                              ; preds = %bb11, %bb1
  ret void

bb5:                                              ; preds = %bb0
  %v82 = extractvalue { i32, i1 } %v26, 0
  %v83 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v84 = extractvalue { i32, i1 } %v83, 1
  %v85 = xor i1 %v84, true
  br i1 %v85, label %bb6, label %bb13

bb6:                                              ; preds = %bb5
  %v86 = extractvalue { i32, i1 } %v83, 0
  %v87 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v17, i32 %v25) #0
  %v88 = extractvalue { i32, i1 } %v87, 1
  %v89 = xor i1 %v88, true
  br i1 %v89, label %bb7, label %bb14

bb7:                                              ; preds = %bb6
  %v90 = extractvalue { i32, i1 } %v87, 0
  %v91 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v92 = load ptr, ptr %v91, align 8
  %v93 = getelementptr inbounds { i32, i32, i32 }, ptr %v92, i32 0, i32 0
  %v94 = load i32, ptr %v93, align 4
  %v95 = getelementptr inbounds { i32, i32, i32 }, ptr %v92, i32 0, i32 1
  %v96 = load i32, ptr %v95, align 4
  %v97 = getelementptr inbounds { i32, i32, i32 }, ptr %v92, i32 0, i32 2
  %v98 = load i32, ptr %v97, align 4
  %v99 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v82, i32 %v94) #0
  %v100 = extractvalue { i32, i1 } %v99, 1
  %v101 = xor i1 %v100, true
  br i1 %v101, label %bb8, label %bb15

bb8:                                              ; preds = %bb7
  %v102 = extractvalue { i32, i1 } %v99, 0
  %v103 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v86, i32 %v96) #0
  %v104 = extractvalue { i32, i1 } %v103, 1
  %v105 = xor i1 %v104, true
  br i1 %v105, label %bb9, label %bb16

bb9:                                              ; preds = %bb8
  %v106 = extractvalue { i32, i1 } %v103, 0
  %v107 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v90, i32 %v98) #0
  %v108 = extractvalue { i32, i1 } %v107, 1
  %v109 = xor i1 %v108, true
  br i1 %v109, label %bb10, label %bb17

bb10:                                             ; preds = %bb9
  %v110 = extractvalue { i32, i1 } %v107, 0
  %v111 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v112 = load ptr, ptr %v111, align 8
  %v113 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 0
  %v114 = load i32, ptr %v113, align 4
  %v115 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 1
  %v116 = load i32, ptr %v115, align 4
  %v117 = mul i32 %v114, %v116
  %v118 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 2
  %v119 = load i32, ptr %v118, align 4
  %v120 = mul i32 %v117, %v119
  %v121 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 3
  %v122 = load i32, ptr %v121, align 4
  %v123 = mul i32 %v120, %v122
  %v124 = icmp uge i32 %v102, %v123
  %v125 = xor i1 %v124, true
  br i1 %v125, label %bb2, label %bb1

bb11:                                             ; preds = %bb3
  %v126 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v11, i32 0, i32 0
  %v127 = load i32, ptr %v126, align 4
  %v128 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 4
  %v129 = load i32, ptr %v128, align 4
  %v130 = mul i32 %v127, %v129
  %v131 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v11, i32 0, i32 1
  %v132 = load i32, ptr %v131, align 4
  %v133 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 5
  %v134 = load i32, ptr %v133, align 4
  %v135 = mul i32 %v132, %v134
  %v136 = add i32 %v130, %v135
  %v137 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v11, i32 0, i32 2
  %v138 = load i32, ptr %v137, align 4
  %v139 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 6
  %v140 = load i32, ptr %v139, align 4
  %v141 = mul i32 %v138, %v140
  %v142 = add i32 %v136, %v141
  %v143 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v11, i32 0, i32 3
  %v144 = load i32, ptr %v143, align 4
  %v145 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v59, i32 0, i32 7
  %v146 = load i32, ptr %v145, align 4
  %v147 = mul i32 %v144, %v146
  %v148 = add i32 %v142, %v147
  %v149 = zext i32 %v148 to i64
  %v150 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v151 = load { ptr, i64 }, ptr %v150, align 8
  %v152 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v153 = load { ptr, i64 }, ptr %v152, align 8
  %v154 = extractvalue { ptr, i64 } %v153, 1
  %v155 = icmp ult i64 %v149, %v154
  %v156 = extractvalue { ptr, i64 } %v153, 0
  %v157 = getelementptr inbounds float, ptr %v156, i64 %v149
  %v158 = load float, ptr %v157, align 4
  %v159 = extractvalue { ptr, i64 } %v151, 0
  %v160 = getelementptr inbounds float, ptr %v159, i64 %v57
  store float %v158, ptr %v160, align 4
  br label %bb4

bb12:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb13:                                             ; preds = %bb5
  call void @llvm.trap() #0
  unreachable

bb14:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb15:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb16:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier.cta.sync.aligned.all(i32) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #1

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32) #4

; Function Attrs: convergent
define { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi ptr [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v2, i32 0, i32 1
  %v5 = load i32, ptr %v4, align 4
  %v6 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v2, i32 0, i32 2
  %v7 = load i32, ptr %v6, align 4
  %v8 = mul i32 %v5, %v7
  %v9 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v2, i32 0, i32 3
  %v10 = load i32, ptr %v9, align 4
  %v11 = mul i32 %v8, %v10
  %v12 = icmp eq i32 %v11, 0
  br i1 %v12, label %bb3, label %bb5

bb1:                                              ; preds = %bb5, %bb4
  %v13 = phi i32 [ %v22, %bb4 ], [ %v27, %bb5 ]
  %v14 = phi i32 [ %v23, %bb4 ], [ %v28, %bb5 ]
  %v15 = insertvalue { i32, i32 } undef, i32 %v13, 0
  %v16 = insertvalue { i32, i32 } %v15, i32 %v14, 1
  %v17 = extractvalue { i32, i32 } %v16, 0
  %v18 = zext i32 %v17 to i64
  %v19 = icmp eq i64 %v18, 0
  br i1 %v19, label %bb8, label %bb2

bb2:                                              ; preds = %bb1
  %v20 = icmp eq i64 %v18, 1
  br i1 %v20, label %bb9, label %bb7

bb3:                                              ; preds = %bb0
  br label %bb4

bb4:                                              ; preds = %bb3
  %v21 = insertvalue { i32, i32 } undef, i32 0, 0
  %v22 = extractvalue { i32, i32 } %v21, 0
  %v23 = extractvalue { i32, i32 } %v21, 1
  br label %bb1

bb5:                                              ; preds = %bb0
  %v24 = udiv i32 %v3, %v11
  %v25 = insertvalue { i32, i32 } undef, i32 1, 0
  %v26 = insertvalue { i32, i32 } %v25, i32 %v24, 1
  %v27 = extractvalue { i32, i32 } %v26, 0
  %v28 = extractvalue { i32, i32 } %v26, 1
  br label %bb1

bb6:                                              ; preds = %bb9, %bb8
  %v29 = phi i32 [ 0, %bb8 ], [ %v34, %bb9 ]
  %v30 = mul i32 %v29, %v11
  %v31 = sub i32 %v3, %v30
  %v32 = mul i32 %v7, %v10
  %v33 = icmp eq i32 %v32, 0
  br i1 %v33, label %bb12, label %bb14

bb7:                                              ; preds = %bb19, %bb11, %bb2
  unreachable

bb8:                                              ; preds = %bb1
  br label %bb6

bb9:                                              ; preds = %bb2
  %v34 = extractvalue { i32, i32 } %v16, 1
  br label %bb6

bb10:                                             ; preds = %bb14, %bb13
  %v35 = phi i32 [ %v44, %bb13 ], [ %v49, %bb14 ]
  %v36 = phi i32 [ %v45, %bb13 ], [ %v50, %bb14 ]
  %v37 = insertvalue { i32, i32 } undef, i32 %v35, 0
  %v38 = insertvalue { i32, i32 } %v37, i32 %v36, 1
  %v39 = extractvalue { i32, i32 } %v38, 0
  %v40 = zext i32 %v39 to i64
  %v41 = icmp eq i64 %v40, 0
  br i1 %v41, label %bb16, label %bb11

bb11:                                             ; preds = %bb10
  %v42 = icmp eq i64 %v40, 1
  br i1 %v42, label %bb17, label %bb7

bb12:                                             ; preds = %bb6
  br label %bb13

bb13:                                             ; preds = %bb12
  %v43 = insertvalue { i32, i32 } undef, i32 0, 0
  %v44 = extractvalue { i32, i32 } %v43, 0
  %v45 = extractvalue { i32, i32 } %v43, 1
  br label %bb10

bb14:                                             ; preds = %bb6
  %v46 = udiv i32 %v31, %v32
  %v47 = insertvalue { i32, i32 } undef, i32 1, 0
  %v48 = insertvalue { i32, i32 } %v47, i32 %v46, 1
  %v49 = extractvalue { i32, i32 } %v48, 0
  %v50 = extractvalue { i32, i32 } %v48, 1
  br label %bb10

bb15:                                             ; preds = %bb17, %bb16
  %v51 = phi i32 [ 0, %bb16 ], [ %v55, %bb17 ]
  %v52 = mul i32 %v51, %v32
  %v53 = sub i32 %v31, %v52
  %v54 = icmp eq i32 %v10, 0
  br i1 %v54, label %bb20, label %bb22

bb16:                                             ; preds = %bb10
  br label %bb15

bb17:                                             ; preds = %bb11
  %v55 = extractvalue { i32, i32 } %v38, 1
  br label %bb15

bb18:                                             ; preds = %bb22, %bb21
  %v56 = phi i32 [ %v65, %bb21 ], [ %v70, %bb22 ]
  %v57 = phi i32 [ %v66, %bb21 ], [ %v71, %bb22 ]
  %v58 = insertvalue { i32, i32 } undef, i32 %v56, 0
  %v59 = insertvalue { i32, i32 } %v58, i32 %v57, 1
  %v60 = extractvalue { i32, i32 } %v59, 0
  %v61 = zext i32 %v60 to i64
  %v62 = icmp eq i64 %v61, 0
  br i1 %v62, label %bb24, label %bb19

bb19:                                             ; preds = %bb18
  %v63 = icmp eq i64 %v61, 1
  br i1 %v63, label %bb25, label %bb7

bb20:                                             ; preds = %bb15
  br label %bb21

bb21:                                             ; preds = %bb20
  %v64 = insertvalue { i32, i32 } undef, i32 0, 0
  %v65 = extractvalue { i32, i32 } %v64, 0
  %v66 = extractvalue { i32, i32 } %v64, 1
  br label %bb18

bb22:                                             ; preds = %bb15
  %v67 = udiv i32 %v53, %v10
  %v68 = insertvalue { i32, i32 } undef, i32 1, 0
  %v69 = insertvalue { i32, i32 } %v68, i32 %v67, 1
  %v70 = extractvalue { i32, i32 } %v69, 0
  %v71 = extractvalue { i32, i32 } %v69, 1
  br label %bb18

bb23:                                             ; preds = %bb25, %bb24
  %v72 = phi i32 [ 0, %bb24 ], [ %v79, %bb25 ]
  %v73 = mul i32 %v72, %v10
  %v74 = sub i32 %v53, %v73
  %v75 = insertvalue { i32, i32, i32, i32 } undef, i32 %v29, 0
  %v76 = insertvalue { i32, i32, i32, i32 } %v75, i32 %v51, 1
  %v77 = insertvalue { i32, i32, i32, i32 } %v76, i32 %v72, 2
  %v78 = insertvalue { i32, i32, i32, i32 } %v77, i32 %v74, 3
  ret { i32, i32, i32, i32 } %v78

bb24:                                             ; preds = %bb18
  br label %bb23

bb25:                                             ; preds = %bb19
  %v79 = extractvalue { i32, i32 } %v59, 1
  br label %bb23
}

; Function Attrs: convergent
define { i32, i32, i32, i32 } @_glamx__UVec4_as_std__ops__Rem___rem(i32 %v0, i32 %v1, i32 %v2, i32 %v3, i32 %v4, i32 %v5, i32 %v6, i32 %v7) #0 {
entry:
  %v8 = insertvalue { i32, i32, i32, i32 } undef, i32 %v0, 0
  %v9 = insertvalue { i32, i32, i32, i32 } %v8, i32 %v1, 1
  %v10 = insertvalue { i32, i32, i32, i32 } %v9, i32 %v2, 2
  %v11 = insertvalue { i32, i32, i32, i32 } %v10, i32 %v3, 3
  %v12 = insertvalue { i32, i32, i32, i32 } undef, i32 %v4, 0
  %v13 = insertvalue { i32, i32, i32, i32 } %v12, i32 %v5, 1
  %v14 = insertvalue { i32, i32, i32, i32 } %v13, i32 %v6, 2
  %v15 = insertvalue { i32, i32, i32, i32 } %v14, i32 %v7, 3
  br label %bb0

bb0:                                              ; preds = %entry
  %v16 = phi { i32, i32, i32, i32 } [ %v11, %entry ]
  %v17 = phi { i32, i32, i32, i32 } [ %v15, %entry ]
  %v18 = alloca { i32, i32, i32, i32 }, align 4
  %v19 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32, i32 } %v16, ptr %v18, align 4
  store { i32, i32, i32, i32 } %v17, ptr %v19, align 4
  %v20 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v19, i32 0, i32 0
  %v23 = load i32, ptr %v22, align 4
  %v24 = icmp eq i32 %v23, 0
  %v25 = xor i1 %v24, true
  br i1 %v25, label %bb1, label %bb5

bb1:                                              ; preds = %bb0
  %v26 = urem i32 %v21, %v23
  %v27 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v28 = load i32, ptr %v27, align 4
  %v29 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v19, i32 0, i32 1
  %v30 = load i32, ptr %v29, align 4
  %v31 = icmp eq i32 %v30, 0
  %v32 = xor i1 %v31, true
  br i1 %v32, label %bb2, label %bb6

bb2:                                              ; preds = %bb1
  %v33 = urem i32 %v28, %v30
  %v34 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v35 = load i32, ptr %v34, align 4
  %v36 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v19, i32 0, i32 2
  %v37 = load i32, ptr %v36, align 4
  %v38 = icmp eq i32 %v37, 0
  %v39 = xor i1 %v38, true
  br i1 %v39, label %bb3, label %bb7

bb3:                                              ; preds = %bb2
  %v40 = urem i32 %v35, %v37
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v18, i32 0, i32 3
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v19, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = icmp eq i32 %v44, 0
  %v46 = xor i1 %v45, true
  br i1 %v46, label %bb4, label %bb8

bb4:                                              ; preds = %bb3
  %v47 = urem i32 %v42, %v44
  %v48 = insertvalue { i32, i32, i32, i32 } undef, i32 %v26, 0
  %v49 = insertvalue { i32, i32, i32, i32 } %v48, i32 %v33, 1
  %v50 = insertvalue { i32, i32, i32, i32 } %v49, i32 %v40, 2
  %v51 = insertvalue { i32, i32, i32, i32 } %v50, i32 %v47, 3
  ret { i32, i32, i32, i32 } %v51

bb5:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb6:                                              ; preds = %bb1
  call void @llvm.trap() #0
  unreachable

bb7:                                              ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb8:                                              ; preds = %bb3
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32) #4

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_sq_norm_cuda_entry_0d630c0411aeeebb0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds float, ptr %v22, i64 %v17
  store float 0.000000e+00, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v103, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v107, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds float, ptr %v43, i64 %v40
  %v45 = load float, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds float, ptr %v54, i64 %v17
  %v56 = load float, ptr %v55, align 4
  %v57 = fmul contract float %v45, %v45
  %v58 = fadd contract float %v56, %v57
  %v59 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v60 = insertvalue { ptr, i64 } %v59, i64 128, 1
  %v61 = extractvalue { ptr, i64 } %v60, 0
  %v62 = getelementptr inbounds float, ptr %v61, i64 %v17
  store float %v58, ptr %v62, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v64 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v65 = load ptr, ptr %v64, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 32, ptr %v65) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v67 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v68 = load ptr, ptr %v67, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 16, ptr %v68) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v70 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v71 = load ptr, ptr %v70, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 8, ptr %v71) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v73 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v74 = load ptr, ptr %v73, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 4, ptr %v74) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v76 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v77 = load ptr, ptr %v76, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 2, ptr %v77) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v79 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v80 = load ptr, ptr %v79, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 1, ptr %v80) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v82 = icmp eq i32 %v12, 0
  br i1 %v82, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v83 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v84 = load { ptr, i64 }, ptr %v83, align 8
  %v85 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v86 = load ptr, ptr %v85, align 8
  %v87 = bitcast ptr %v86 to ptr
  %v88 = insertvalue { ptr, i64 } undef, ptr %v87, 0
  %v89 = insertvalue { ptr, i64 } %v88, i64 128, 1
  %v90 = extractvalue { ptr, i64 } %v89, 0
  %v91 = getelementptr inbounds float, ptr %v90, i64 0
  %v92 = load float, ptr %v91, align 4
  %v93 = extractvalue { ptr, i64 } %v84, 0
  %v94 = getelementptr inbounds float, ptr %v93, i64 0
  store float %v92, ptr %v94, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v95 = insertvalue { i32, i32 } undef, i32 0, 0
  %v96 = extractvalue { i32, i32 } %v95, 0
  %v97 = extractvalue { i32, i32 } %v95, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v98 = add i32 %v29, 128
  %v99 = insertvalue { i32, i32 } undef, i32 1, 0
  %v100 = insertvalue { i32, i32 } %v99, i32 %v29, 1
  %v101 = extractvalue { i32, i32 } %v100, 0
  %v102 = extractvalue { i32, i32 } %v100, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v103 = phi i32 [ %v29, %bb14 ], [ %v98, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = phi i32 [ %v97, %bb14 ], [ %v102, %bb15 ]
  %v106 = insertvalue { i32, i32 } undef, i32 %v104, 0
  %v107 = insertvalue { i32, i32 } %v106, i32 %v105, 1
  %v108 = extractvalue { i32, i32 } %v107, 0
  %v109 = zext i32 %v108 to i64
  %v110 = icmp eq i64 %v109, 0
  br i1 %v110, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v111 = icmp eq i64 %v109, 1
  br i1 %v111, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v112 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v113 = load ptr, ptr %v112, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 64, ptr %v113) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds float, ptr %v12, i64 %v3
  %v14 = load float, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds float, ptr %v20, i64 %v16
  %v22 = load float, ptr %v21, align 4
  %v23 = call float @_f32_as_std__ops__Add___add(float %v14, float %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds float, ptr %v26, i64 %v3
  store float %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define float @_f32_as_std__ops__Add___add(float %v0, float %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi float [ %v0, %entry ]
  %v3 = phi float [ %v1, %entry ]
  %v4 = fadd contract float %v2, %v3
  ret float %v4
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_u32_cuda_entry_9385d3dbc46369560B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 1, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = mul i32 %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds i32, ptr %v60, i64 %v17
  store i32 %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulmEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_u32_as_std__ops__Mul___mul(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define i32 @_u32_as_std__ops__Mul___mul(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v2, i32 %v3) #0
  %v5 = extractvalue { i32, i1 } %v4, 1
  %v6 = xor i1 %v5, true
  br i1 %v6, label %bb1, label %bb2

bb1:                                              ; preds = %bb0
  %v7 = extractvalue { i32, i1 } %v4, 0
  ret i32 %v7

bb2:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_i32_cuda_entry_9147a409e1cd0ef70B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 1, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = mul i32 %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds i32, ptr %v60, i64 %v17
  store i32 %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mullEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_i32_as_std__ops__Mul___mul(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define i32 @_i32_as_std__ops__Mul___mul(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = call { i32, i1 } @llvm.smul.with.overflow.i32(i32 %v2, i32 %v3) #0
  %v5 = extractvalue { i32, i1 } %v4, 1
  %v6 = xor i1 %v5, true
  br i1 %v6, label %bb1, label %bb2

bb1:                                              ; preds = %bb0
  %v7 = extractvalue { i32, i1 } %v4, 0
  ret i32 %v7

bb2:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.smul.with.overflow.i32(i32, i32) #4

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_mul_f32_cuda_entry_a95c9f8793f560340B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds float, ptr %v22, i64 %v17
  store float 1.000000e+00, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds float, ptr %v43, i64 %v40
  %v45 = load float, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds float, ptr %v54, i64 %v17
  %v56 = load float, ptr %v55, align 4
  %v57 = fmul contract float %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds float, ptr %v60, i64 %v17
  store float %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds float, ptr %v89, i64 0
  %v91 = load float, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds float, ptr %v92, i64 0
  store float %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_mulfEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds float, ptr %v12, i64 %v3
  %v14 = load float, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds float, ptr %v20, i64 %v16
  %v22 = load float, ptr %v21, align 4
  %v23 = call float @_f32_as_std__ops__Mul___mul(float %v14, float %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds float, ptr %v26, i64 %v3
  store float %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define float @_f32_as_std__ops__Mul___mul(float %v0, float %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi float [ %v0, %entry ]
  %v3 = phi float [ %v1, %entry ]
  %v4 = fmul contract float %v2, %v3
  ret float %v4
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb15, label %bb26

bb1:                                              ; preds = %bb20, %bb5
  %v27 = phi i32 [ %v149, %bb5 ], [ %v136, %bb20 ]
  %v28 = icmp uge i32 %v27, %v140
  %v29 = xor i1 %v28, true
  br i1 %v29, label %bb22, label %bb21

bb2:                                              ; preds = %bb24
  unreachable

bb3:                                              ; preds = %bb24
  %v30 = extractvalue { i32, i32 } %v153, 1
  %v31 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v32 = load { ptr, i64 }, ptr %v31, align 8
  %v33 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load ptr, ptr %v33, align 8
  %v35 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v34, i32 0, i32 7
  %v36 = load i32, ptr %v35, align 4
  %v37 = mul i32 %v30, %v36
  %v38 = zext i32 %v37 to i64
  %v39 = extractvalue { ptr, i64 } %v32, 1
  %v40 = icmp ult i64 %v38, %v39
  %v41 = extractvalue { ptr, i64 } %v32, 0
  %v42 = getelementptr inbounds i32, ptr %v41, i64 %v38
  %v43 = load i32, ptr %v42, align 4
  %v44 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v45 = load ptr, ptr %v44, align 8
  %v46 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v47 = load ptr, ptr %v46, align 8
  %v48 = bitcast ptr %v47 to ptr
  %v49 = insertvalue { ptr, i64 } undef, ptr %v48, 0
  %v50 = insertvalue { ptr, i64 } %v49, i64 128, 1
  %v51 = icmp ult i64 %v129, 128
  %v52 = extractvalue { ptr, i64 } %v50, 0
  %v53 = getelementptr inbounds i32, ptr %v52, i64 %v129
  %v54 = load i32, ptr %v53, align 4
  %v55 = call i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v54, i32 %v43) #0
  br label %bb5

bb4:                                              ; preds = %bb23
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb25

bb5:                                              ; preds = %bb3
  %v57 = insertvalue { ptr, i64 } undef, ptr %v45, 0
  %v58 = insertvalue { ptr, i64 } %v57, i64 128, 1
  %v59 = extractvalue { ptr, i64 } %v58, 0
  %v60 = getelementptr inbounds i32, ptr %v59, i64 %v129
  store i32 %v55, ptr %v60, align 4
  br label %bb1

bb6:                                              ; preds = %bb25
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v62 = load ptr, ptr %v61, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 32, ptr %v62) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v64 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v65 = load ptr, ptr %v64, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 16, ptr %v65) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v67 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v68 = load ptr, ptr %v67, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 8, ptr %v68) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v70 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v71 = load ptr, ptr %v70, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 4, ptr %v71) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v73 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v74 = load ptr, ptr %v73, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 2, ptr %v74) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v76 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v77 = load ptr, ptr %v76, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 1, ptr %v77) #0
  br label %bb12

bb12:                                             ; preds = %bb11
  %v79 = icmp eq i32 %v124, 0
  br i1 %v79, label %bb13, label %bb14

bb13:                                             ; preds = %bb12
  %v80 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v81 = load { ptr, i64 }, ptr %v80, align 8
  %v82 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v83 = load ptr, ptr %v82, align 8
  %v84 = bitcast ptr %v83 to ptr
  %v85 = insertvalue { ptr, i64 } undef, ptr %v84, 0
  %v86 = insertvalue { ptr, i64 } %v85, i64 128, 1
  %v87 = extractvalue { ptr, i64 } %v86, 0
  %v88 = getelementptr inbounds i32, ptr %v87, i64 0
  %v89 = load i32, ptr %v88, align 4
  %v90 = extractvalue { ptr, i64 } %v81, 0
  %v91 = getelementptr inbounds i32, ptr %v90, i64 0
  store i32 %v89, ptr %v91, align 4
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  ret void

bb15:                                             ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v24, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb16, label %bb27

bb16:                                             ; preds = %bb15
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb17, label %bb28

bb17:                                             ; preds = %bb16
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb18, label %bb29

bb18:                                             ; preds = %bb17
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb19, label %bb30

bb19:                                             ; preds = %bb18
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb20, label %bb31

bb20:                                             ; preds = %bb19
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v128 = load i32, ptr %v127, align 4
  %v129 = zext i32 %v124 to i64
  %v130 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v131 = load ptr, ptr %v130, align 8
  %v132 = insertvalue { ptr, i64 } undef, ptr %v131, 0
  %v133 = insertvalue { ptr, i64 } %v132, i64 128, 1
  %v134 = extractvalue { ptr, i64 } %v133, 0
  %v135 = getelementptr inbounds i32, ptr %v134, i64 %v129
  store i32 -1, ptr %v135, align 4
  %v136 = trunc i64 %v129 to i32
  %v137 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v138 = load ptr, ptr %v137, align 8
  %v139 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v138, i32 0, i32 3
  %v140 = load i32, ptr %v139, align 4
  br label %bb1

bb21:                                             ; preds = %bb1
  %v141 = insertvalue { i32, i32 } undef, i32 0, 0
  %v142 = extractvalue { i32, i32 } %v141, 0
  %v143 = extractvalue { i32, i32 } %v141, 1
  br label %bb23

bb22:                                             ; preds = %bb1
  %v144 = add i32 %v27, 128
  %v145 = insertvalue { i32, i32 } undef, i32 1, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v27, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = extractvalue { i32, i32 } %v146, 1
  br label %bb23

bb23:                                             ; preds = %bb22, %bb21
  %v149 = phi i32 [ %v27, %bb21 ], [ %v144, %bb22 ]
  %v150 = phi i32 [ %v142, %bb21 ], [ %v147, %bb22 ]
  %v151 = phi i32 [ %v143, %bb21 ], [ %v148, %bb22 ]
  %v152 = insertvalue { i32, i32 } undef, i32 %v150, 0
  %v153 = insertvalue { i32, i32 } %v152, i32 %v151, 1
  %v154 = extractvalue { i32, i32 } %v153, 0
  %v155 = zext i32 %v154 to i64
  %v156 = icmp eq i64 %v155, 0
  br i1 %v156, label %bb4, label %bb24

bb24:                                             ; preds = %bb23
  %v157 = icmp eq i64 %v155, 1
  br i1 %v157, label %bb3, label %bb2

bb25:                                             ; preds = %bb4
  %v158 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v159 = load ptr, ptr %v158, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v129, i64 64, ptr %v159) #0
  br label %bb6

bb26:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb27:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb28:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb29:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable

bb30:                                             ; preds = %bb18
  call void @llvm.trap() #0
  unreachable

bb31:                                             ; preds = %bb19
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = alloca i32, align 4
  %v5 = alloca i32, align 4
  store i32 %v2, ptr %v4, align 4
  store i32 %v3, ptr %v5, align 4
  %v6 = bitcast ptr %v5 to ptr
  %v7 = bitcast ptr %v4 to ptr
  %v8 = call i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_u32___lt(ptr %v6, ptr %v7) #0
  br label %bb1

bb1:                                              ; preds = %bb0
  %v9 = xor i1 %v8, true
  br i1 %v9, label %bb3, label %bb2

bb2:                                              ; preds = %bb1
  %v10 = load i32, ptr %v5, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  %v11 = load i32, ptr %v4, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %v12 = phi i32 [ %v10, %bb2 ], [ %v11, %bb3 ]
  ret i32 %v12
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_u32_cuda_entry_7719dff2e2bb523e___closure_0___reduce_workspace_min(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: alwaysinline convergent
define i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_u32___lt(ptr %v0, ptr %v1) #5 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi ptr [ %v0, %entry ]
  %v3 = phi ptr [ %v1, %entry ]
  %v4 = load i32, ptr %v2, align 4
  %v5 = load i32, ptr %v3, align 4
  %v6 = icmp ult i32 %v4, %v5
  ret i1 %v6
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c23720B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb15, label %bb26

bb1:                                              ; preds = %bb20, %bb5
  %v27 = phi i32 [ %v149, %bb5 ], [ %v136, %bb20 ]
  %v28 = icmp uge i32 %v27, %v140
  %v29 = xor i1 %v28, true
  br i1 %v29, label %bb22, label %bb21

bb2:                                              ; preds = %bb24
  unreachable

bb3:                                              ; preds = %bb24
  %v30 = extractvalue { i32, i32 } %v153, 1
  %v31 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v32 = load { ptr, i64 }, ptr %v31, align 8
  %v33 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load ptr, ptr %v33, align 8
  %v35 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v34, i32 0, i32 7
  %v36 = load i32, ptr %v35, align 4
  %v37 = mul i32 %v30, %v36
  %v38 = zext i32 %v37 to i64
  %v39 = extractvalue { ptr, i64 } %v32, 1
  %v40 = icmp ult i64 %v38, %v39
  %v41 = extractvalue { ptr, i64 } %v32, 0
  %v42 = getelementptr inbounds i32, ptr %v41, i64 %v38
  %v43 = load i32, ptr %v42, align 4
  %v44 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v45 = load ptr, ptr %v44, align 8
  %v46 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v47 = load ptr, ptr %v46, align 8
  %v48 = bitcast ptr %v47 to ptr
  %v49 = insertvalue { ptr, i64 } undef, ptr %v48, 0
  %v50 = insertvalue { ptr, i64 } %v49, i64 128, 1
  %v51 = icmp ult i64 %v129, 128
  %v52 = extractvalue { ptr, i64 } %v50, 0
  %v53 = getelementptr inbounds i32, ptr %v52, i64 %v129
  %v54 = load i32, ptr %v53, align 4
  %v55 = call i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v54, i32 %v43) #0
  br label %bb5

bb4:                                              ; preds = %bb23
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb25

bb5:                                              ; preds = %bb3
  %v57 = insertvalue { ptr, i64 } undef, ptr %v45, 0
  %v58 = insertvalue { ptr, i64 } %v57, i64 128, 1
  %v59 = extractvalue { ptr, i64 } %v58, 0
  %v60 = getelementptr inbounds i32, ptr %v59, i64 %v129
  store i32 %v55, ptr %v60, align 4
  br label %bb1

bb6:                                              ; preds = %bb25
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v62 = load ptr, ptr %v61, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 32, ptr %v62) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v64 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v65 = load ptr, ptr %v64, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 16, ptr %v65) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v67 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v68 = load ptr, ptr %v67, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 8, ptr %v68) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v70 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v71 = load ptr, ptr %v70, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 4, ptr %v71) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v73 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v74 = load ptr, ptr %v73, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 2, ptr %v74) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v76 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v77 = load ptr, ptr %v76, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 1, ptr %v77) #0
  br label %bb12

bb12:                                             ; preds = %bb11
  %v79 = icmp eq i32 %v124, 0
  br i1 %v79, label %bb13, label %bb14

bb13:                                             ; preds = %bb12
  %v80 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v81 = load { ptr, i64 }, ptr %v80, align 8
  %v82 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v83 = load ptr, ptr %v82, align 8
  %v84 = bitcast ptr %v83 to ptr
  %v85 = insertvalue { ptr, i64 } undef, ptr %v84, 0
  %v86 = insertvalue { ptr, i64 } %v85, i64 128, 1
  %v87 = extractvalue { ptr, i64 } %v86, 0
  %v88 = getelementptr inbounds i32, ptr %v87, i64 0
  %v89 = load i32, ptr %v88, align 4
  %v90 = extractvalue { ptr, i64 } %v81, 0
  %v91 = getelementptr inbounds i32, ptr %v90, i64 0
  store i32 %v89, ptr %v91, align 4
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  ret void

bb15:                                             ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v24, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb16, label %bb27

bb16:                                             ; preds = %bb15
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb17, label %bb28

bb17:                                             ; preds = %bb16
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb18, label %bb29

bb18:                                             ; preds = %bb17
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb19, label %bb30

bb19:                                             ; preds = %bb18
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb20, label %bb31

bb20:                                             ; preds = %bb19
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = getelementptr inbounds { i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v128 = load i32, ptr %v127, align 4
  %v129 = zext i32 %v124 to i64
  %v130 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v131 = load ptr, ptr %v130, align 8
  %v132 = insertvalue { ptr, i64 } undef, ptr %v131, 0
  %v133 = insertvalue { ptr, i64 } %v132, i64 128, 1
  %v134 = extractvalue { ptr, i64 } %v133, 0
  %v135 = getelementptr inbounds i32, ptr %v134, i64 %v129
  store i32 2147483647, ptr %v135, align 4
  %v136 = trunc i64 %v129 to i32
  %v137 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v138 = load ptr, ptr %v137, align 8
  %v139 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v138, i32 0, i32 3
  %v140 = load i32, ptr %v139, align 4
  br label %bb1

bb21:                                             ; preds = %bb1
  %v141 = insertvalue { i32, i32 } undef, i32 0, 0
  %v142 = extractvalue { i32, i32 } %v141, 0
  %v143 = extractvalue { i32, i32 } %v141, 1
  br label %bb23

bb22:                                             ; preds = %bb1
  %v144 = add i32 %v27, 128
  %v145 = insertvalue { i32, i32 } undef, i32 1, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v27, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = extractvalue { i32, i32 } %v146, 1
  br label %bb23

bb23:                                             ; preds = %bb22, %bb21
  %v149 = phi i32 [ %v27, %bb21 ], [ %v144, %bb22 ]
  %v150 = phi i32 [ %v142, %bb21 ], [ %v147, %bb22 ]
  %v151 = phi i32 [ %v143, %bb21 ], [ %v148, %bb22 ]
  %v152 = insertvalue { i32, i32 } undef, i32 %v150, 0
  %v153 = insertvalue { i32, i32 } %v152, i32 %v151, 1
  %v154 = extractvalue { i32, i32 } %v153, 0
  %v155 = zext i32 %v154 to i64
  %v156 = icmp eq i64 %v155, 0
  br i1 %v156, label %bb4, label %bb24

bb24:                                             ; preds = %bb23
  %v157 = icmp eq i64 %v155, 1
  br i1 %v157, label %bb3, label %bb2

bb25:                                             ; preds = %bb4
  %v158 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v159 = load ptr, ptr %v158, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v129, i64 64, ptr %v159) #0
  br label %bb6

bb26:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb27:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb28:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb29:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable

bb30:                                             ; preds = %bb18
  call void @llvm.trap() #0
  unreachable

bb31:                                             ; preds = %bb19
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = alloca i32, align 4
  %v5 = alloca i32, align 4
  store i32 %v2, ptr %v4, align 4
  store i32 %v3, ptr %v5, align 4
  %v6 = bitcast ptr %v5 to ptr
  %v7 = bitcast ptr %v4 to ptr
  %v8 = call i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_i32___lt(ptr %v6, ptr %v7) #0
  br label %bb1

bb1:                                              ; preds = %bb0
  %v9 = xor i1 %v8, true
  br i1 %v9, label %bb3, label %bb2

bb2:                                              ; preds = %bb1
  %v10 = load i32, ptr %v5, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  %v11 = load i32, ptr %v4, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %v12 = phi i32 [ %v10, %bb2 ], [ %v11, %bb3 ]
  ret i32 %v12
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_i32_cuda_entry_df8859089b3c2372___closure_0___reduce_workspace_min(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3minCsblS8XiqXAbY_13vortx_shaders(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: alwaysinline convergent
define i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_i32___lt(ptr %v0, ptr %v1) #5 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi ptr [ %v0, %entry ]
  %v3 = phi ptr [ %v1, %entry ]
  %v4 = load i32, ptr %v2, align 4
  %v5 = load i32, ptr %v3, align 4
  %v6 = icmp slt i32 %v4, %v5
  ret i1 %v6
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb14, label %bb26

bb1:                                              ; preds = %bb25, %bb19
  %v27 = phi i32 [ %v135, %bb19 ], [ %v148, %bb25 ]
  %v28 = icmp uge i32 %v27, %v139
  %v29 = xor i1 %v28, true
  br i1 %v29, label %bb21, label %bb20

bb2:                                              ; preds = %bb23
  unreachable

bb3:                                              ; preds = %bb23
  %v30 = extractvalue { i32, i32 } %v152, 1
  %v31 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v32 = load { ptr, i64 }, ptr %v31, align 8
  %v33 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load ptr, ptr %v33, align 8
  %v35 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v34, i32 0, i32 7
  %v36 = load i32, ptr %v35, align 4
  %v37 = mul i32 %v30, %v36
  %v38 = zext i32 %v37 to i64
  %v39 = extractvalue { ptr, i64 } %v32, 1
  %v40 = icmp ult i64 %v38, %v39
  %v41 = extractvalue { ptr, i64 } %v32, 0
  %v42 = getelementptr inbounds float, ptr %v41, i64 %v38
  %v43 = load float, ptr %v42, align 4
  %v44 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v45 = load ptr, ptr %v44, align 8
  %v46 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v47 = load ptr, ptr %v46, align 8
  %v48 = bitcast ptr %v47 to ptr
  %v49 = insertvalue { ptr, i64 } undef, ptr %v48, 0
  %v50 = insertvalue { ptr, i64 } %v49, i64 128, 1
  %v51 = icmp ult i64 %v128, 128
  %v52 = extractvalue { ptr, i64 } %v50, 0
  %v53 = getelementptr inbounds float, ptr %v52, i64 %v128
  %v54 = load float, ptr %v53, align 4
  %v55 = fcmp uno float %v54, %v54
  %v56 = fcmp ole float %v43, %v54
  %v57 = select i1 %v56, float %v43, float %v54
  %v58 = select i1 %v55, float %v43, float %v57
  br label %bb25

bb4:                                              ; preds = %bb22
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb24

bb5:                                              ; preds = %bb24
  %v60 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v61 = load ptr, ptr %v60, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 32, ptr %v61) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v63 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v64 = load ptr, ptr %v63, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 16, ptr %v64) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v66 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v67 = load ptr, ptr %v66, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 8, ptr %v67) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v69 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v70 = load ptr, ptr %v69, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 4, ptr %v70) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v72 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v73 = load ptr, ptr %v72, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 2, ptr %v73) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v75 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v76 = load ptr, ptr %v75, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 1, ptr %v76) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v78 = icmp eq i32 %v123, 0
  br i1 %v78, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v82 = load ptr, ptr %v81, align 8
  %v83 = bitcast ptr %v82 to ptr
  %v84 = insertvalue { ptr, i64 } undef, ptr %v83, 0
  %v85 = insertvalue { ptr, i64 } %v84, i64 128, 1
  %v86 = extractvalue { ptr, i64 } %v85, 0
  %v87 = getelementptr inbounds float, ptr %v86, i64 0
  %v88 = load float, ptr %v87, align 4
  %v89 = extractvalue { ptr, i64 } %v80, 0
  %v90 = getelementptr inbounds float, ptr %v89, i64 0
  store float %v88, ptr %v90, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb0
  %v91 = extractvalue { i32, i1 } %v24, 0
  %v92 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v93 = extractvalue { i32, i1 } %v92, 1
  %v94 = xor i1 %v93, true
  br i1 %v94, label %bb15, label %bb27

bb15:                                             ; preds = %bb14
  %v95 = extractvalue { i32, i1 } %v92, 0
  %v96 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v97 = extractvalue { i32, i1 } %v96, 1
  %v98 = xor i1 %v97, true
  br i1 %v98, label %bb16, label %bb28

bb16:                                             ; preds = %bb15
  %v99 = extractvalue { i32, i1 } %v96, 0
  %v100 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v101 = load ptr, ptr %v100, align 8
  %v102 = getelementptr inbounds { i32, i32, i32 }, ptr %v101, i32 0, i32 0
  %v103 = load i32, ptr %v102, align 4
  %v104 = getelementptr inbounds { i32, i32, i32 }, ptr %v101, i32 0, i32 1
  %v105 = load i32, ptr %v104, align 4
  %v106 = getelementptr inbounds { i32, i32, i32 }, ptr %v101, i32 0, i32 2
  %v107 = load i32, ptr %v106, align 4
  %v108 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v91, i32 %v103) #0
  %v109 = extractvalue { i32, i1 } %v108, 1
  %v110 = xor i1 %v109, true
  br i1 %v110, label %bb17, label %bb29

bb17:                                             ; preds = %bb16
  %v111 = extractvalue { i32, i1 } %v108, 0
  %v112 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v95, i32 %v105) #0
  %v113 = extractvalue { i32, i1 } %v112, 1
  %v114 = xor i1 %v113, true
  br i1 %v114, label %bb18, label %bb30

bb18:                                             ; preds = %bb17
  %v115 = extractvalue { i32, i1 } %v112, 0
  %v116 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v99, i32 %v107) #0
  %v117 = extractvalue { i32, i1 } %v116, 1
  %v118 = xor i1 %v117, true
  br i1 %v118, label %bb19, label %bb31

bb19:                                             ; preds = %bb18
  %v119 = extractvalue { i32, i1 } %v116, 0
  %v120 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v121 = load ptr, ptr %v120, align 8
  %v122 = getelementptr inbounds { i32, i32, i32 }, ptr %v121, i32 0, i32 0
  %v123 = load i32, ptr %v122, align 4
  %v124 = getelementptr inbounds { i32, i32, i32 }, ptr %v121, i32 0, i32 1
  %v125 = load i32, ptr %v124, align 4
  %v126 = getelementptr inbounds { i32, i32, i32 }, ptr %v121, i32 0, i32 2
  %v127 = load i32, ptr %v126, align 4
  %v128 = zext i32 %v123 to i64
  %v129 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v130 = load ptr, ptr %v129, align 8
  %v131 = insertvalue { ptr, i64 } undef, ptr %v130, 0
  %v132 = insertvalue { ptr, i64 } %v131, i64 128, 1
  %v133 = extractvalue { ptr, i64 } %v132, 0
  %v134 = getelementptr inbounds float, ptr %v133, i64 %v128
  store float 0x43ABC16D60000000, ptr %v134, align 4
  %v135 = trunc i64 %v128 to i32
  %v136 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v137 = load ptr, ptr %v136, align 8
  %v138 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v137, i32 0, i32 3
  %v139 = load i32, ptr %v138, align 4
  br label %bb1

bb20:                                             ; preds = %bb1
  %v140 = insertvalue { i32, i32 } undef, i32 0, 0
  %v141 = extractvalue { i32, i32 } %v140, 0
  %v142 = extractvalue { i32, i32 } %v140, 1
  br label %bb22

bb21:                                             ; preds = %bb1
  %v143 = add i32 %v27, 128
  %v144 = insertvalue { i32, i32 } undef, i32 1, 0
  %v145 = insertvalue { i32, i32 } %v144, i32 %v27, 1
  %v146 = extractvalue { i32, i32 } %v145, 0
  %v147 = extractvalue { i32, i32 } %v145, 1
  br label %bb22

bb22:                                             ; preds = %bb21, %bb20
  %v148 = phi i32 [ %v27, %bb20 ], [ %v143, %bb21 ]
  %v149 = phi i32 [ %v141, %bb20 ], [ %v146, %bb21 ]
  %v150 = phi i32 [ %v142, %bb20 ], [ %v147, %bb21 ]
  %v151 = insertvalue { i32, i32 } undef, i32 %v149, 0
  %v152 = insertvalue { i32, i32 } %v151, i32 %v150, 1
  %v153 = extractvalue { i32, i32 } %v152, 0
  %v154 = zext i32 %v153 to i64
  %v155 = icmp eq i64 %v154, 0
  br i1 %v155, label %bb4, label %bb23

bb23:                                             ; preds = %bb22
  %v156 = icmp eq i64 %v154, 1
  br i1 %v156, label %bb3, label %bb2

bb24:                                             ; preds = %bb4
  %v157 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v158 = load ptr, ptr %v157, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v128, i64 64, ptr %v158) #0
  br label %bb5

bb25:                                             ; preds = %bb3
  %v160 = insertvalue { ptr, i64 } undef, ptr %v45, 0
  %v161 = insertvalue { ptr, i64 } %v160, i64 128, 1
  %v162 = extractvalue { ptr, i64 } %v161, 0
  %v163 = getelementptr inbounds float, ptr %v162, i64 %v128
  store float %v58, ptr %v163, align 4
  br label %bb1

bb26:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb27:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb28:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable

bb29:                                             ; preds = %bb16
  call void @llvm.trap() #0
  unreachable

bb30:                                             ; preds = %bb17
  call void @llvm.trap() #0
  unreachable

bb31:                                             ; preds = %bb18
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_min_f32_cuda_entry_acce11c934fa7efe___closure_0___reduce_workspace_min(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb2, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds float, ptr %v12, i64 %v3
  %v14 = load float, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds float, ptr %v20, i64 %v16
  %v22 = load float, ptr %v21, align 4
  %v23 = fcmp uno float %v14, %v14
  %v24 = fcmp ole float %v22, %v14
  %v25 = select i1 %v24, float %v22, float %v14
  %v26 = select i1 %v23, float %v22, float %v25
  br label %bb3

bb2:                                              ; preds = %bb3, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb3:                                              ; preds = %bb1
  %v28 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v29 = insertvalue { ptr, i64 } %v28, i64 128, 1
  %v30 = extractvalue { ptr, i64 } %v29, 0
  %v31 = getelementptr inbounds float, ptr %v30, i64 %v3
  store float %v26, ptr %v31, align 4
  br label %bb2

bb4:                                              ; preds = %bb2
  ret void
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a70B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 0, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb5, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb5 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb16, label %bb15

bb2:                                              ; preds = %bb18
  unreachable

bb3:                                              ; preds = %bb18
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = call i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v56, i32 %v45) #0
  br label %bb5

bb4:                                              ; preds = %bb17
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb19

bb5:                                              ; preds = %bb3
  %v59 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v60 = insertvalue { ptr, i64 } %v59, i64 128, 1
  %v61 = extractvalue { ptr, i64 } %v60, 0
  %v62 = getelementptr inbounds i32, ptr %v61, i64 %v17
  store i32 %v57, ptr %v62, align 4
  br label %bb1

bb6:                                              ; preds = %bb19
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 32, ptr %v64) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 16, ptr %v67) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 8, ptr %v70) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 4, ptr %v73) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 2, ptr %v76) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 1, ptr %v79) #0
  br label %bb12

bb12:                                             ; preds = %bb11
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb13, label %bb14

bb13:                                             ; preds = %bb12
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  ret void

bb15:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb17

bb16:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb17

bb17:                                             ; preds = %bb16, %bb15
  %v102 = phi i32 [ %v29, %bb15 ], [ %v97, %bb16 ]
  %v103 = phi i32 [ %v95, %bb15 ], [ %v100, %bb16 ]
  %v104 = phi i32 [ %v96, %bb15 ], [ %v101, %bb16 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb18

bb18:                                             ; preds = %bb17
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb19:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v17, i64 64, ptr %v112) #0
  br label %bb6
}

; Function Attrs: convergent
define i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = alloca i32, align 4
  %v5 = alloca i32, align 4
  store i32 %v2, ptr %v4, align 4
  store i32 %v3, ptr %v5, align 4
  %v6 = bitcast ptr %v5 to ptr
  %v7 = bitcast ptr %v4 to ptr
  %v8 = call i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_u32___lt(ptr %v6, ptr %v7) #0
  br label %bb1

bb1:                                              ; preds = %bb0
  %v9 = xor i1 %v8, true
  br i1 %v9, label %bb3, label %bb2

bb2:                                              ; preds = %bb1
  %v10 = load i32, ptr %v4, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  %v11 = load i32, ptr %v5, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %v12 = phi i32 [ %v10, %bb2 ], [ %v11, %bb3 ]
  ret i32 %v12
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_u32_cuda_entry_1f11ed5faf5641a7___closure_0___reduce_workspace_max(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_RNvYmNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b97470B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 -2147483648, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb5, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb5 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb16, label %bb15

bb2:                                              ; preds = %bb18
  unreachable

bb3:                                              ; preds = %bb18
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = call i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v56, i32 %v45) #0
  br label %bb5

bb4:                                              ; preds = %bb17
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb19

bb5:                                              ; preds = %bb3
  %v59 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v60 = insertvalue { ptr, i64 } %v59, i64 128, 1
  %v61 = extractvalue { ptr, i64 } %v60, 0
  %v62 = getelementptr inbounds i32, ptr %v61, i64 %v17
  store i32 %v57, ptr %v62, align 4
  br label %bb1

bb6:                                              ; preds = %bb19
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 32, ptr %v64) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 16, ptr %v67) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 8, ptr %v70) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 4, ptr %v73) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 2, ptr %v76) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 1, ptr %v79) #0
  br label %bb12

bb12:                                             ; preds = %bb11
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb13, label %bb14

bb13:                                             ; preds = %bb12
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  ret void

bb15:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb17

bb16:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb17

bb17:                                             ; preds = %bb16, %bb15
  %v102 = phi i32 [ %v29, %bb15 ], [ %v97, %bb16 ]
  %v103 = phi i32 [ %v95, %bb15 ], [ %v100, %bb16 ]
  %v104 = phi i32 [ %v96, %bb15 ], [ %v101, %bb16 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb18

bb18:                                             ; preds = %bb17
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb19:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v17, i64 64, ptr %v112) #0
  br label %bb6
}

; Function Attrs: convergent
define i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = alloca i32, align 4
  %v5 = alloca i32, align 4
  store i32 %v2, ptr %v4, align 4
  store i32 %v3, ptr %v5, align 4
  %v6 = bitcast ptr %v5 to ptr
  %v7 = bitcast ptr %v4 to ptr
  %v8 = call i1 @std__cmp__impls___impl_std__cmp__PartialOrd_for_i32___lt(ptr %v6, ptr %v7) #0
  br label %bb1

bb1:                                              ; preds = %bb0
  %v9 = xor i1 %v8, true
  br i1 %v9, label %bb3, label %bb2

bb2:                                              ; preds = %bb1
  %v10 = load i32, ptr %v4, align 4
  br label %bb4

bb3:                                              ; preds = %bb1
  %v11 = load i32, ptr %v5, align 4
  br label %bb4

bb4:                                              ; preds = %bb3, %bb2
  %v12 = phi i32 [ %v10, %bb2 ], [ %v11, %bb3 ]
  ret i32 %v12
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_i32_cuda_entry_38e9e429508b9747___closure_0___reduce_workspace_max(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_RNvYlNtNtCsiQ4CSjCKWVc_4core3cmp3Ord3maxCsblS8XiqXAbY_13vortx_shaders(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e70B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds float, ptr %v22, i64 %v17
  store float 0xC3ABC16D60000000, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb19, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v101, %bb19 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v105, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds float, ptr %v43, i64 %v40
  %v45 = load float, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds float, ptr %v54, i64 %v17
  %v56 = load float, ptr %v55, align 4
  %v57 = fcmp uno float %v56, %v56
  %v58 = fcmp oge float %v45, %v56
  %v59 = select i1 %v58, float %v45, float %v56
  %v60 = select i1 %v57, float %v45, float %v59
  br label %bb19

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v62 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v63 = load ptr, ptr %v62, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 32, ptr %v63) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v65 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v66 = load ptr, ptr %v65, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 16, ptr %v66) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v68 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v69 = load ptr, ptr %v68, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 8, ptr %v69) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v71 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v72 = load ptr, ptr %v71, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 4, ptr %v72) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v74 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v75 = load ptr, ptr %v74, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 2, ptr %v75) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v77 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v78 = load ptr, ptr %v77, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 1, ptr %v78) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v80 = icmp eq i32 %v12, 0
  br i1 %v80, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v81 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v82 = load { ptr, i64 }, ptr %v81, align 8
  %v83 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v84 = load ptr, ptr %v83, align 8
  %v85 = bitcast ptr %v84 to ptr
  %v86 = insertvalue { ptr, i64 } undef, ptr %v85, 0
  %v87 = insertvalue { ptr, i64 } %v86, i64 128, 1
  %v88 = extractvalue { ptr, i64 } %v87, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 0
  %v90 = load float, ptr %v89, align 4
  %v91 = extractvalue { ptr, i64 } %v82, 0
  %v92 = getelementptr inbounds float, ptr %v91, i64 0
  store float %v90, ptr %v92, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v93 = insertvalue { i32, i32 } undef, i32 0, 0
  %v94 = extractvalue { i32, i32 } %v93, 0
  %v95 = extractvalue { i32, i32 } %v93, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v96 = add i32 %v29, 128
  %v97 = insertvalue { i32, i32 } undef, i32 1, 0
  %v98 = insertvalue { i32, i32 } %v97, i32 %v29, 1
  %v99 = extractvalue { i32, i32 } %v98, 0
  %v100 = extractvalue { i32, i32 } %v98, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v101 = phi i32 [ %v29, %bb14 ], [ %v96, %bb15 ]
  %v102 = phi i32 [ %v94, %bb14 ], [ %v99, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = insertvalue { i32, i32 } undef, i32 %v102, 0
  %v105 = insertvalue { i32, i32 } %v104, i32 %v103, 1
  %v106 = extractvalue { i32, i32 } %v105, 0
  %v107 = zext i32 %v106 to i64
  %v108 = icmp eq i64 %v107, 0
  br i1 %v108, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v109 = icmp eq i64 %v107, 1
  br i1 %v109, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v110 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v111 = load ptr, ptr %v110, align 8
  call void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v17, i64 64, ptr %v111) #0
  br label %bb5

bb19:                                             ; preds = %bb3
  %v113 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v114 = insertvalue { ptr, i64 } %v113, i64 128, 1
  %v115 = extractvalue { ptr, i64 } %v114, 0
  %v116 = getelementptr inbounds float, ptr %v115, i64 %v17
  store float %v60, ptr %v116, align 4
  br label %bb1
}

; Function Attrs: convergent
define void @vortx_shaders__linalg__reduce__cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_max_f32_cuda_entry_a05c26155a54d6e7___closure_0___reduce_workspace_max(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb2, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds float, ptr %v12, i64 %v3
  %v14 = load float, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds float, ptr %v20, i64 %v16
  %v22 = load float, ptr %v21, align 4
  %v23 = fcmp uno float %v14, %v14
  %v24 = fcmp oge float %v22, %v14
  %v25 = select i1 %v24, float %v22, float %v14
  %v26 = select i1 %v23, float %v22, float %v25
  br label %bb3

bb2:                                              ; preds = %bb3, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb3:                                              ; preds = %bb1
  %v28 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v29 = insertvalue { ptr, i64 } %v28, i64 128, 1
  %v30 = extractvalue { ptr, i64 } %v29, 0
  %v31 = getelementptr inbounds float, ptr %v30, i64 %v3
  store float %v26, ptr %v31, align 4
  br label %bb2

bb4:                                              ; preds = %bb2
  ret void
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_u32_cuda_entry_acb034c2382b28640B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 0, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = add i32 %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds i32, ptr %v60, i64 %v17
  store i32 %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_summEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_u32_as_std__ops__Add___add(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define i32 @_u32_as_std__ops__Add___add(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v2, i32 %v3) #0
  %v5 = extractvalue { i32, i1 } %v4, 1
  %v6 = xor i1 %v5, true
  br i1 %v6, label %bb1, label %bb2

bb1:                                              ; preds = %bb0
  %v7 = extractvalue { i32, i1 } %v4, 0
  ret i32 %v7

bb2:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_i32_cuda_entry_bef18bb3c5d9cef10B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds i32, ptr %v22, i64 %v17
  store i32 0, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds i32, ptr %v43, i64 %v40
  %v45 = load i32, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds i32, ptr %v54, i64 %v17
  %v56 = load i32, ptr %v55, align 4
  %v57 = add i32 %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds i32, ptr %v60, i64 %v17
  store i32 %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds i32, ptr %v89, i64 0
  %v91 = load i32, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds i32, ptr %v92, i64 0
  store i32 %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumlEB6_(i64 %v0, i64 %v1, ptr %v2) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v3 = phi i64 [ %v0, %entry ]
  %v4 = phi i64 [ %v1, %entry ]
  %v5 = phi ptr [ %v2, %entry ]
  %v6 = icmp ult i64 %v3, %v4
  %v7 = xor i1 %v6, true
  br i1 %v7, label %bb3, label %bb1

bb1:                                              ; preds = %bb0
  %v8 = bitcast ptr %v5 to ptr
  %v9 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v10 = insertvalue { ptr, i64 } %v9, i64 128, 1
  %v11 = icmp ult i64 %v3, 128
  %v12 = extractvalue { ptr, i64 } %v10, 0
  %v13 = getelementptr inbounds i32, ptr %v12, i64 %v3
  %v14 = load i32, ptr %v13, align 4
  %v15 = bitcast ptr %v5 to ptr
  %v16 = add i64 %v3, %v4
  %v17 = insertvalue { ptr, i64 } undef, ptr %v15, 0
  %v18 = insertvalue { ptr, i64 } %v17, i64 128, 1
  %v19 = icmp ult i64 %v16, 128
  %v20 = extractvalue { ptr, i64 } %v18, 0
  %v21 = getelementptr inbounds i32, ptr %v20, i64 %v16
  %v22 = load i32, ptr %v21, align 4
  %v23 = call i32 @_i32_as_std__ops__Add___add(i32 %v14, i32 %v22) #0
  br label %bb2

bb2:                                              ; preds = %bb1
  %v24 = insertvalue { ptr, i64 } undef, ptr %v5, 0
  %v25 = insertvalue { ptr, i64 } %v24, i64 128, 1
  %v26 = extractvalue { ptr, i64 } %v25, 0
  %v27 = getelementptr inbounds i32, ptr %v26, i64 %v3
  store i32 %v23, ptr %v27, align 4
  br label %bb3

bb3:                                              ; preds = %bb2, %bb0
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb4

bb4:                                              ; preds = %bb3
  ret void
}

; Function Attrs: convergent
define i32 @_i32_as_std__ops__Add___add(i32 %v0, i32 %v1) #0 {
entry:
  br label %bb0

bb0:                                              ; preds = %entry
  %v2 = phi i32 [ %v0, %entry ]
  %v3 = phi i32 [ %v1, %entry ]
  %v4 = call { i32, i1 } @llvm.sadd.with.overflow.i32(i32 %v2, i32 %v3) #0
  %v5 = extractvalue { i32, i1 } %v4, 1
  %v6 = xor i1 %v5, true
  br i1 %v6, label %bb1, label %bb2

bb1:                                              ; preds = %bb0
  %v7 = extractvalue { i32, i1 } %v4, 0
  ret i32 %v7

bb2:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i32, i1 } @llvm.sadd.with.overflow.i32(i32, i32) #4

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_reduce_add_f32_cuda_entry_f78190141748e0450B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v10 = load ptr, ptr %v9, align 8
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = zext i32 %v12 to i64
  %v18 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v19 = load ptr, ptr %v18, align 8
  %v20 = insertvalue { ptr, i64 } undef, ptr %v19, 0
  %v21 = insertvalue { ptr, i64 } %v20, i64 128, 1
  %v22 = extractvalue { ptr, i64 } %v21, 0
  %v23 = getelementptr inbounds float, ptr %v22, i64 %v17
  store float 0.000000e+00, ptr %v23, align 4
  %v24 = trunc i64 %v17 to i32
  %v25 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v26 = load ptr, ptr %v25, align 8
  %v27 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v26, i32 0, i32 3
  %v28 = load i32, ptr %v27, align 4
  br label %bb1

bb1:                                              ; preds = %bb3, %bb0
  %v29 = phi i32 [ %v24, %bb0 ], [ %v102, %bb3 ]
  %v30 = icmp uge i32 %v29, %v28
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb15, label %bb14

bb2:                                              ; preds = %bb17
  unreachable

bb3:                                              ; preds = %bb17
  %v32 = extractvalue { i32, i32 } %v106, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v34 = load { ptr, i64 }, ptr %v33, align 8
  %v35 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v38 = load i32, ptr %v37, align 4
  %v39 = mul i32 %v32, %v38
  %v40 = zext i32 %v39 to i64
  %v41 = extractvalue { ptr, i64 } %v34, 1
  %v42 = icmp ult i64 %v40, %v41
  %v43 = extractvalue { ptr, i64 } %v34, 0
  %v44 = getelementptr inbounds float, ptr %v43, i64 %v40
  %v45 = load float, ptr %v44, align 4
  %v46 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v47 = load ptr, ptr %v46, align 8
  %v48 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v49 = load ptr, ptr %v48, align 8
  %v50 = bitcast ptr %v49 to ptr
  %v51 = insertvalue { ptr, i64 } undef, ptr %v50, 0
  %v52 = insertvalue { ptr, i64 } %v51, i64 128, 1
  %v53 = icmp ult i64 %v17, 128
  %v54 = extractvalue { ptr, i64 } %v52, 0
  %v55 = getelementptr inbounds float, ptr %v54, i64 %v17
  %v56 = load float, ptr %v55, align 4
  %v57 = fadd contract float %v56, %v45
  %v58 = insertvalue { ptr, i64 } undef, ptr %v47, 0
  %v59 = insertvalue { ptr, i64 } %v58, i64 128, 1
  %v60 = extractvalue { ptr, i64 } %v59, 0
  %v61 = getelementptr inbounds float, ptr %v60, i64 %v17
  store float %v57, ptr %v61, align 4
  br label %bb1

bb4:                                              ; preds = %bb16
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb18

bb5:                                              ; preds = %bb18
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v64 = load ptr, ptr %v63, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 32, ptr %v64) #0
  br label %bb6

bb6:                                              ; preds = %bb5
  %v66 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v67 = load ptr, ptr %v66, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 16, ptr %v67) #0
  br label %bb7

bb7:                                              ; preds = %bb6
  %v69 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v70 = load ptr, ptr %v69, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 8, ptr %v70) #0
  br label %bb8

bb8:                                              ; preds = %bb7
  %v72 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v73 = load ptr, ptr %v72, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 4, ptr %v73) #0
  br label %bb9

bb9:                                              ; preds = %bb8
  %v75 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v76 = load ptr, ptr %v75, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 2, ptr %v76) #0
  br label %bb10

bb10:                                             ; preds = %bb9
  %v78 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v79 = load ptr, ptr %v78, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 1, ptr %v79) #0
  br label %bb11

bb11:                                             ; preds = %bb10
  %v81 = icmp eq i32 %v12, 0
  br i1 %v81, label %bb12, label %bb13

bb12:                                             ; preds = %bb11
  %v82 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v83 = load { ptr, i64 }, ptr %v82, align 8
  %v84 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v85 = load ptr, ptr %v84, align 8
  %v86 = bitcast ptr %v85 to ptr
  %v87 = insertvalue { ptr, i64 } undef, ptr %v86, 0
  %v88 = insertvalue { ptr, i64 } %v87, i64 128, 1
  %v89 = extractvalue { ptr, i64 } %v88, 0
  %v90 = getelementptr inbounds float, ptr %v89, i64 0
  %v91 = load float, ptr %v90, align 4
  %v92 = extractvalue { ptr, i64 } %v83, 0
  %v93 = getelementptr inbounds float, ptr %v92, i64 0
  store float %v91, ptr %v93, align 4
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  ret void

bb14:                                             ; preds = %bb1
  %v94 = insertvalue { i32, i32 } undef, i32 0, 0
  %v95 = extractvalue { i32, i32 } %v94, 0
  %v96 = extractvalue { i32, i32 } %v94, 1
  br label %bb16

bb15:                                             ; preds = %bb1
  %v97 = add i32 %v29, 128
  %v98 = insertvalue { i32, i32 } undef, i32 1, 0
  %v99 = insertvalue { i32, i32 } %v98, i32 %v29, 1
  %v100 = extractvalue { i32, i32 } %v99, 0
  %v101 = extractvalue { i32, i32 } %v99, 1
  br label %bb16

bb16:                                             ; preds = %bb15, %bb14
  %v102 = phi i32 [ %v29, %bb14 ], [ %v97, %bb15 ]
  %v103 = phi i32 [ %v95, %bb14 ], [ %v100, %bb15 ]
  %v104 = phi i32 [ %v96, %bb14 ], [ %v101, %bb15 ]
  %v105 = insertvalue { i32, i32 } undef, i32 %v103, 0
  %v106 = insertvalue { i32, i32 } %v105, i32 %v104, 1
  %v107 = extractvalue { i32, i32 } %v106, 0
  %v108 = zext i32 %v107 to i64
  %v109 = icmp eq i64 %v108, 0
  br i1 %v109, label %bb4, label %bb17

bb17:                                             ; preds = %bb16
  %v110 = icmp eq i64 %v108, 1
  br i1 %v110, label %bb3, label %bb2

bb18:                                             ; preds = %bb4
  %v111 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v112 = load ptr, ptr %v111, align 8
  call void @_RINvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg6reduce20reduce_workspace_sumfEB6_(i64 %v17, i64 64, ptr %v112) #0
  br label %bb5
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_sub_cuda_entry_e94075e99138db0f0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v142, %bb5 ], [ %v112, %bb11 ]
  %v29 = icmp uge i32 %v28, %v133
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v146, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = zext i32 %v59 to i64
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v38, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v40, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v42, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v44, %v75
  %v77 = add i32 %v73, %v76
  %v78 = zext i32 %v77 to i64
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = extractvalue { ptr, i64 } %v80, 1
  %v82 = icmp ult i64 %v78, %v81
  %v83 = extractvalue { ptr, i64 } %v80, 0
  %v84 = getelementptr inbounds float, ptr %v83, i64 %v78
  %v85 = load float, ptr %v84, align 4
  %v86 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v87 = load { ptr, i64 }, ptr %v86, align 8
  %v88 = extractvalue { ptr, i64 } %v87, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 %v60
  %v90 = load float, ptr %v89, align 4
  %v91 = fsub contract float %v90, %v85
  store float %v91, ptr %v89, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v25, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = mul i32 %v124, %v126
  %v128 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v129 = load i32, ptr %v128, align 4
  %v130 = mul i32 %v127, %v129
  %v131 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 3
  %v132 = load i32, ptr %v131, align 4
  %v133 = mul i32 %v130, %v132
  br label %bb1

bb12:                                             ; preds = %bb1
  %v134 = insertvalue { i32, i32 } undef, i32 0, 0
  %v135 = extractvalue { i32, i32 } %v134, 0
  %v136 = extractvalue { i32, i32 } %v134, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v137 = add i32 %v28, 16776960
  %v138 = insertvalue { i32, i32 } undef, i32 1, 0
  %v139 = insertvalue { i32, i32 } %v138, i32 %v28, 1
  %v140 = extractvalue { i32, i32 } %v139, 0
  %v141 = extractvalue { i32, i32 } %v139, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v142 = phi i32 [ %v28, %bb12 ], [ %v137, %bb13 ]
  %v143 = phi i32 [ %v135, %bb12 ], [ %v140, %bb13 ]
  %v144 = phi i32 [ %v136, %bb12 ], [ %v141, %bb13 ]
  %v145 = insertvalue { i32, i32 } undef, i32 %v143, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v144, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = zext i32 %v147 to i64
  %v149 = icmp eq i64 %v148, 0
  br i1 %v149, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v150 = icmp eq i64 %v148, 1
  br i1 %v150, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_mul_cuda_entry_239868a540f343ef0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v142, %bb5 ], [ %v112, %bb11 ]
  %v29 = icmp uge i32 %v28, %v133
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v146, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = zext i32 %v59 to i64
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v38, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v40, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v42, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v44, %v75
  %v77 = add i32 %v73, %v76
  %v78 = zext i32 %v77 to i64
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = extractvalue { ptr, i64 } %v80, 1
  %v82 = icmp ult i64 %v78, %v81
  %v83 = extractvalue { ptr, i64 } %v80, 0
  %v84 = getelementptr inbounds float, ptr %v83, i64 %v78
  %v85 = load float, ptr %v84, align 4
  %v86 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v87 = load { ptr, i64 }, ptr %v86, align 8
  %v88 = extractvalue { ptr, i64 } %v87, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 %v60
  %v90 = load float, ptr %v89, align 4
  %v91 = fmul contract float %v90, %v85
  store float %v91, ptr %v89, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v25, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = mul i32 %v124, %v126
  %v128 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v129 = load i32, ptr %v128, align 4
  %v130 = mul i32 %v127, %v129
  %v131 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 3
  %v132 = load i32, ptr %v131, align 4
  %v133 = mul i32 %v130, %v132
  br label %bb1

bb12:                                             ; preds = %bb1
  %v134 = insertvalue { i32, i32 } undef, i32 0, 0
  %v135 = extractvalue { i32, i32 } %v134, 0
  %v136 = extractvalue { i32, i32 } %v134, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v137 = add i32 %v28, 16776960
  %v138 = insertvalue { i32, i32 } undef, i32 1, 0
  %v139 = insertvalue { i32, i32 } %v138, i32 %v28, 1
  %v140 = extractvalue { i32, i32 } %v139, 0
  %v141 = extractvalue { i32, i32 } %v139, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v142 = phi i32 [ %v28, %bb12 ], [ %v137, %bb13 ]
  %v143 = phi i32 [ %v135, %bb12 ], [ %v140, %bb13 ]
  %v144 = phi i32 [ %v136, %bb12 ], [ %v141, %bb13 ]
  %v145 = insertvalue { i32, i32 } undef, i32 %v143, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v144, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = zext i32 %v147 to i64
  %v149 = icmp eq i64 %v148, 0
  br i1 %v149, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v150 = icmp eq i64 %v148, 1
  br i1 %v150, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_div_cuda_entry_865343e0959a920e0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v142, %bb5 ], [ %v112, %bb11 ]
  %v29 = icmp uge i32 %v28, %v133
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v146, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = zext i32 %v59 to i64
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v38, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v40, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v42, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v44, %v75
  %v77 = add i32 %v73, %v76
  %v78 = zext i32 %v77 to i64
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = extractvalue { ptr, i64 } %v80, 1
  %v82 = icmp ult i64 %v78, %v81
  %v83 = extractvalue { ptr, i64 } %v80, 0
  %v84 = getelementptr inbounds float, ptr %v83, i64 %v78
  %v85 = load float, ptr %v84, align 4
  %v86 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v87 = load { ptr, i64 }, ptr %v86, align 8
  %v88 = extractvalue { ptr, i64 } %v87, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 %v60
  %v90 = load float, ptr %v89, align 4
  %v91 = fdiv contract float %v90, %v85
  store float %v91, ptr %v89, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v25, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = mul i32 %v124, %v126
  %v128 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v129 = load i32, ptr %v128, align 4
  %v130 = mul i32 %v127, %v129
  %v131 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 3
  %v132 = load i32, ptr %v131, align 4
  %v133 = mul i32 %v130, %v132
  br label %bb1

bb12:                                             ; preds = %bb1
  %v134 = insertvalue { i32, i32 } undef, i32 0, 0
  %v135 = extractvalue { i32, i32 } %v134, 0
  %v136 = extractvalue { i32, i32 } %v134, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v137 = add i32 %v28, 16776960
  %v138 = insertvalue { i32, i32 } undef, i32 1, 0
  %v139 = insertvalue { i32, i32 } %v138, i32 %v28, 1
  %v140 = extractvalue { i32, i32 } %v139, 0
  %v141 = extractvalue { i32, i32 } %v139, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v142 = phi i32 [ %v28, %bb12 ], [ %v137, %bb13 ]
  %v143 = phi i32 [ %v135, %bb12 ], [ %v140, %bb13 ]
  %v144 = phi i32 [ %v136, %bb12 ], [ %v141, %bb13 ]
  %v145 = insertvalue { i32, i32 } undef, i32 %v143, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v144, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = zext i32 %v147 to i64
  %v149 = icmp eq i64 %v148, 0
  br i1 %v149, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v150 = icmp eq i64 %v148, 1
  br i1 %v150, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign98cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_with_offsets_cuda_entry_8d5fda2b2d898a900B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v150, %bb5 ], [ %v120, %bb11 ]
  %v29 = icmp uge i32 %v28, %v141
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v154, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v61 = load ptr, ptr %v60, align 8
  %v62 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v61, i32 0, i32 4
  %v63 = load i32, ptr %v62, align 4
  %v64 = mul i32 %v38, %v63
  %v65 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v61, i32 0, i32 5
  %v66 = load i32, ptr %v65, align 4
  %v67 = mul i32 %v40, %v66
  %v68 = add i32 %v64, %v67
  %v69 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v61, i32 0, i32 6
  %v70 = load i32, ptr %v69, align 4
  %v71 = mul i32 %v42, %v70
  %v72 = add i32 %v68, %v71
  %v73 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v61, i32 0, i32 7
  %v74 = load i32, ptr %v73, align 4
  %v75 = mul i32 %v44, %v74
  %v76 = add i32 %v72, %v75
  %v77 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v78 = load { ptr, i64 }, ptr %v77, align 8
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load ptr, ptr %v79, align 8
  %v81 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v80, i32 0, i32 0
  %v82 = load i32, ptr %v81, align 4
  %v83 = add i32 %v82, %v59
  %v84 = zext i32 %v83 to i64
  %v85 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 6
  %v86 = load { ptr, i64 }, ptr %v85, align 8
  %v87 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v88 = load ptr, ptr %v87, align 8
  %v89 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v88, i32 0, i32 1
  %v90 = load i32, ptr %v89, align 4
  %v91 = add i32 %v90, %v76
  %v92 = zext i32 %v91 to i64
  %v93 = extractvalue { ptr, i64 } %v86, 1
  %v94 = icmp ult i64 %v92, %v93
  %v95 = extractvalue { ptr, i64 } %v86, 0
  %v96 = getelementptr inbounds float, ptr %v95, i64 %v92
  %v97 = load float, ptr %v96, align 4
  %v98 = extractvalue { ptr, i64 } %v78, 0
  %v99 = getelementptr inbounds float, ptr %v98, i64 %v84
  store float %v97, ptr %v99, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v100 = extractvalue { i32, i1 } %v25, 0
  %v101 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v102 = extractvalue { i32, i1 } %v101, 1
  %v103 = xor i1 %v102, true
  br i1 %v103, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v104 = extractvalue { i32, i1 } %v101, 0
  %v105 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v106 = extractvalue { i32, i1 } %v105, 1
  %v107 = xor i1 %v106, true
  br i1 %v107, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v108 = extractvalue { i32, i1 } %v105, 0
  %v109 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v110 = load ptr, ptr %v109, align 8
  %v111 = getelementptr inbounds { i32, i32, i32 }, ptr %v110, i32 0, i32 0
  %v112 = load i32, ptr %v111, align 4
  %v113 = getelementptr inbounds { i32, i32, i32 }, ptr %v110, i32 0, i32 1
  %v114 = load i32, ptr %v113, align 4
  %v115 = getelementptr inbounds { i32, i32, i32 }, ptr %v110, i32 0, i32 2
  %v116 = load i32, ptr %v115, align 4
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v112) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v104, i32 %v114) #0
  %v122 = extractvalue { i32, i1 } %v121, 1
  %v123 = xor i1 %v122, true
  br i1 %v123, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v124 = extractvalue { i32, i1 } %v121, 0
  %v125 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v108, i32 %v116) #0
  %v126 = extractvalue { i32, i1 } %v125, 1
  %v127 = xor i1 %v126, true
  br i1 %v127, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v128 = extractvalue { i32, i1 } %v125, 0
  %v129 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v130 = load ptr, ptr %v129, align 8
  %v131 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v130, i32 0, i32 0
  %v132 = load i32, ptr %v131, align 4
  %v133 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v130, i32 0, i32 1
  %v134 = load i32, ptr %v133, align 4
  %v135 = mul i32 %v132, %v134
  %v136 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v130, i32 0, i32 2
  %v137 = load i32, ptr %v136, align 4
  %v138 = mul i32 %v135, %v137
  %v139 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v130, i32 0, i32 3
  %v140 = load i32, ptr %v139, align 4
  %v141 = mul i32 %v138, %v140
  br label %bb1

bb12:                                             ; preds = %bb1
  %v142 = insertvalue { i32, i32 } undef, i32 0, 0
  %v143 = extractvalue { i32, i32 } %v142, 0
  %v144 = extractvalue { i32, i32 } %v142, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v145 = add i32 %v28, 16776960
  %v146 = insertvalue { i32, i32 } undef, i32 1, 0
  %v147 = insertvalue { i32, i32 } %v146, i32 %v28, 1
  %v148 = extractvalue { i32, i32 } %v147, 0
  %v149 = extractvalue { i32, i32 } %v147, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v150 = phi i32 [ %v28, %bb12 ], [ %v145, %bb13 ]
  %v151 = phi i32 [ %v143, %bb12 ], [ %v148, %bb13 ]
  %v152 = phi i32 [ %v144, %bb12 ], [ %v149, %bb13 ]
  %v153 = insertvalue { i32, i32 } undef, i32 %v151, 0
  %v154 = insertvalue { i32, i32 } %v153, i32 %v152, 1
  %v155 = extractvalue { i32, i32 } %v154, 0
  %v156 = zext i32 %v155 to i64
  %v157 = icmp eq i64 %v156, 0
  br i1 %v157, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v158 = icmp eq i64 %v156, 1
  br i1 %v158, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign85cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_copy_cuda_entry_ffa93d26528da1950B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v140, %bb5 ], [ %v110, %bb11 ]
  %v29 = icmp uge i32 %v28, %v131
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v144, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = zext i32 %v59 to i64
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v38, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v40, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v42, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v44, %v75
  %v77 = add i32 %v73, %v76
  %v78 = zext i32 %v77 to i64
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v82 = load { ptr, i64 }, ptr %v81, align 8
  %v83 = extractvalue { ptr, i64 } %v82, 1
  %v84 = icmp ult i64 %v78, %v83
  %v85 = extractvalue { ptr, i64 } %v82, 0
  %v86 = getelementptr inbounds float, ptr %v85, i64 %v78
  %v87 = load float, ptr %v86, align 4
  %v88 = extractvalue { ptr, i64 } %v80, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 %v60
  store float %v87, ptr %v89, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v90 = extractvalue { i32, i1 } %v25, 0
  %v91 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v92 = extractvalue { i32, i1 } %v91, 1
  %v93 = xor i1 %v92, true
  br i1 %v93, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v94 = extractvalue { i32, i1 } %v91, 0
  %v95 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v96 = extractvalue { i32, i1 } %v95, 1
  %v97 = xor i1 %v96, true
  br i1 %v97, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v98 = extractvalue { i32, i1 } %v95, 0
  %v99 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v100 = load ptr, ptr %v99, align 8
  %v101 = getelementptr inbounds { i32, i32, i32 }, ptr %v100, i32 0, i32 0
  %v102 = load i32, ptr %v101, align 4
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v100, i32 0, i32 1
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v100, i32 0, i32 2
  %v106 = load i32, ptr %v105, align 4
  %v107 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v90, i32 %v102) #0
  %v108 = extractvalue { i32, i1 } %v107, 1
  %v109 = xor i1 %v108, true
  br i1 %v109, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v110 = extractvalue { i32, i1 } %v107, 0
  %v111 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v94, i32 %v104) #0
  %v112 = extractvalue { i32, i1 } %v111, 1
  %v113 = xor i1 %v112, true
  br i1 %v113, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v114 = extractvalue { i32, i1 } %v111, 0
  %v115 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v98, i32 %v106) #0
  %v116 = extractvalue { i32, i1 } %v115, 1
  %v117 = xor i1 %v116, true
  br i1 %v117, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v118 = extractvalue { i32, i1 } %v115, 0
  %v119 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v120 = load ptr, ptr %v119, align 8
  %v121 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v120, i32 0, i32 0
  %v122 = load i32, ptr %v121, align 4
  %v123 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v120, i32 0, i32 1
  %v124 = load i32, ptr %v123, align 4
  %v125 = mul i32 %v122, %v124
  %v126 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v120, i32 0, i32 2
  %v127 = load i32, ptr %v126, align 4
  %v128 = mul i32 %v125, %v127
  %v129 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v120, i32 0, i32 3
  %v130 = load i32, ptr %v129, align 4
  %v131 = mul i32 %v128, %v130
  br label %bb1

bb12:                                             ; preds = %bb1
  %v132 = insertvalue { i32, i32 } undef, i32 0, 0
  %v133 = extractvalue { i32, i32 } %v132, 0
  %v134 = extractvalue { i32, i32 } %v132, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v135 = add i32 %v28, 16776960
  %v136 = insertvalue { i32, i32 } undef, i32 1, 0
  %v137 = insertvalue { i32, i32 } %v136, i32 %v28, 1
  %v138 = extractvalue { i32, i32 } %v137, 0
  %v139 = extractvalue { i32, i32 } %v137, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v140 = phi i32 [ %v28, %bb12 ], [ %v135, %bb13 ]
  %v141 = phi i32 [ %v133, %bb12 ], [ %v138, %bb13 ]
  %v142 = phi i32 [ %v134, %bb12 ], [ %v139, %bb13 ]
  %v143 = insertvalue { i32, i32 } undef, i32 %v141, 0
  %v144 = insertvalue { i32, i32 } %v143, i32 %v142, 1
  %v145 = extractvalue { i32, i32 } %v144, 0
  %v146 = zext i32 %v145 to i64
  %v147 = icmp eq i64 %v146, 0
  br i1 %v147, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v148 = icmp eq i64 %v146, 1
  br i1 %v148, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg9op_assign84cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_add_cuda_entry_2a8e78d1ecd9fc940B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { i32, i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v11 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v12 = load i32, ptr %v11, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v18 = load ptr, ptr %v17, align 8
  %v19 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 0
  %v20 = load i32, ptr %v19, align 4
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 1
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v18, i32 0, i32 2
  %v24 = load i32, ptr %v23, align 4
  %v25 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v12, i32 %v20) #0
  %v26 = extractvalue { i32, i1 } %v25, 1
  %v27 = xor i1 %v26, true
  br i1 %v27, label %bb6, label %bb16

bb1:                                              ; preds = %bb11, %bb5
  %v28 = phi i32 [ %v142, %bb5 ], [ %v112, %bb11 ]
  %v29 = icmp uge i32 %v28, %v133
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb13, label %bb12

bb2:                                              ; preds = %bb15
  unreachable

bb3:                                              ; preds = %bb15
  %v31 = extractvalue { i32, i32 } %v146, 1
  %v32 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v33 = load ptr, ptr %v32, align 8
  %v34 = call { i32, i32, i32, i32 } @vortx_shaders__linalg__shape__Shape__decompose(ptr %v33, i32 %v31) #0
  store { i32, i32, i32, i32 } %v34, ptr %v10, align 4
  br label %bb5

bb4:                                              ; preds = %bb14
  ret void

bb5:                                              ; preds = %bb3
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 0
  %v38 = load i32, ptr %v37, align 4
  %v39 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 1
  %v40 = load i32, ptr %v39, align 4
  %v41 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds { i32, i32, i32, i32 }, ptr %v10, i32 0, i32 3
  %v44 = load i32, ptr %v43, align 4
  %v45 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 4
  %v46 = load i32, ptr %v45, align 4
  %v47 = mul i32 %v38, %v46
  %v48 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 5
  %v49 = load i32, ptr %v48, align 4
  %v50 = mul i32 %v40, %v49
  %v51 = add i32 %v47, %v50
  %v52 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 6
  %v53 = load i32, ptr %v52, align 4
  %v54 = mul i32 %v42, %v53
  %v55 = add i32 %v51, %v54
  %v56 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 7
  %v57 = load i32, ptr %v56, align 4
  %v58 = mul i32 %v44, %v57
  %v59 = add i32 %v55, %v58
  %v60 = zext i32 %v59 to i64
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v38, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v40, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v42, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v44, %v75
  %v77 = add i32 %v73, %v76
  %v78 = zext i32 %v77 to i64
  %v79 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v80 = load { ptr, i64 }, ptr %v79, align 8
  %v81 = extractvalue { ptr, i64 } %v80, 1
  %v82 = icmp ult i64 %v78, %v81
  %v83 = extractvalue { ptr, i64 } %v80, 0
  %v84 = getelementptr inbounds float, ptr %v83, i64 %v78
  %v85 = load float, ptr %v84, align 4
  %v86 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v87 = load { ptr, i64 }, ptr %v86, align 8
  %v88 = extractvalue { ptr, i64 } %v87, 0
  %v89 = getelementptr inbounds float, ptr %v88, i64 %v60
  %v90 = load float, ptr %v89, align 4
  %v91 = fadd contract float %v90, %v85
  store float %v91, ptr %v89, align 4
  br label %bb1

bb6:                                              ; preds = %bb0
  %v92 = extractvalue { i32, i1 } %v25, 0
  %v93 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v94 = extractvalue { i32, i1 } %v93, 1
  %v95 = xor i1 %v94, true
  br i1 %v95, label %bb7, label %bb17

bb7:                                              ; preds = %bb6
  %v96 = extractvalue { i32, i1 } %v93, 0
  %v97 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v98 = extractvalue { i32, i1 } %v97, 1
  %v99 = xor i1 %v98, true
  br i1 %v99, label %bb8, label %bb18

bb8:                                              ; preds = %bb7
  %v100 = extractvalue { i32, i1 } %v97, 0
  %v101 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v102 = load ptr, ptr %v101, align 8
  %v103 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 0
  %v104 = load i32, ptr %v103, align 4
  %v105 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 1
  %v106 = load i32, ptr %v105, align 4
  %v107 = getelementptr inbounds { i32, i32, i32 }, ptr %v102, i32 0, i32 2
  %v108 = load i32, ptr %v107, align 4
  %v109 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v92, i32 %v104) #0
  %v110 = extractvalue { i32, i1 } %v109, 1
  %v111 = xor i1 %v110, true
  br i1 %v111, label %bb9, label %bb19

bb9:                                              ; preds = %bb8
  %v112 = extractvalue { i32, i1 } %v109, 0
  %v113 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v96, i32 %v106) #0
  %v114 = extractvalue { i32, i1 } %v113, 1
  %v115 = xor i1 %v114, true
  br i1 %v115, label %bb10, label %bb20

bb10:                                             ; preds = %bb9
  %v116 = extractvalue { i32, i1 } %v113, 0
  %v117 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v100, i32 %v108) #0
  %v118 = extractvalue { i32, i1 } %v117, 1
  %v119 = xor i1 %v118, true
  br i1 %v119, label %bb11, label %bb21

bb11:                                             ; preds = %bb10
  %v120 = extractvalue { i32, i1 } %v117, 0
  %v121 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v122 = load ptr, ptr %v121, align 8
  %v123 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 0
  %v124 = load i32, ptr %v123, align 4
  %v125 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 1
  %v126 = load i32, ptr %v125, align 4
  %v127 = mul i32 %v124, %v126
  %v128 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 2
  %v129 = load i32, ptr %v128, align 4
  %v130 = mul i32 %v127, %v129
  %v131 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v122, i32 0, i32 3
  %v132 = load i32, ptr %v131, align 4
  %v133 = mul i32 %v130, %v132
  br label %bb1

bb12:                                             ; preds = %bb1
  %v134 = insertvalue { i32, i32 } undef, i32 0, 0
  %v135 = extractvalue { i32, i32 } %v134, 0
  %v136 = extractvalue { i32, i32 } %v134, 1
  br label %bb14

bb13:                                             ; preds = %bb1
  %v137 = add i32 %v28, 16776960
  %v138 = insertvalue { i32, i32 } undef, i32 1, 0
  %v139 = insertvalue { i32, i32 } %v138, i32 %v28, 1
  %v140 = extractvalue { i32, i32 } %v139, 0
  %v141 = extractvalue { i32, i32 } %v139, 1
  br label %bb14

bb14:                                             ; preds = %bb13, %bb12
  %v142 = phi i32 [ %v28, %bb12 ], [ %v137, %bb13 ]
  %v143 = phi i32 [ %v135, %bb12 ], [ %v140, %bb13 ]
  %v144 = phi i32 [ %v136, %bb12 ], [ %v141, %bb13 ]
  %v145 = insertvalue { i32, i32 } undef, i32 %v143, 0
  %v146 = insertvalue { i32, i32 } %v145, i32 %v144, 1
  %v147 = extractvalue { i32, i32 } %v146, 0
  %v148 = zext i32 %v147 to i64
  %v149 = icmp eq i64 %v148, 0
  br i1 %v149, label %bb4, label %bb15

bb15:                                             ; preds = %bb14
  %v150 = icmp eq i64 %v148, 1
  br i1 %v150, label %bb3, label %bb2

bb16:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb17:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable

bb18:                                             ; preds = %bb7
  call void @llvm.trap() #0
  unreachable

bb19:                                             ; preds = %bb8
  call void @llvm.trap() #0
  unreachable

bb20:                                             ; preds = %bb9
  call void @llvm.trap() #0
  unreachable

bb21:                                             ; preds = %bb10
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_tiled_cuda_entry_21aa8599370d695c0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca [4 x { float, float, float, float }], align 4
  %v11 = alloca [4 x float], align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v17 = load i32, ptr %v16, align 4
  %v18 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v19 = load ptr, ptr %v18, align 8
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 0
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 1
  %v23 = load i32, ptr %v22, align 4
  %v24 = getelementptr inbounds { i32, i32, i32 }, ptr %v19, i32 0, i32 2
  %v25 = load i32, ptr %v24, align 4
  %v26 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v27 = extractvalue { i32, i1 } %v26, 1
  %v28 = xor i1 %v27, true
  br i1 %v28, label %bb38, label %bb66

bb1:                                              ; preds = %bb43, %bb37
  %v29 = phi i32 [ %v389, %bb37 ], [ 0, %bb43 ]
  %v30 = icmp ult i32 %v29, %v380
  %v31 = xor i1 %v30, true
  br i1 %v31, label %bb45, label %bb44

bb2:                                              ; preds = %bb47
  unreachable

bb3:                                              ; preds = %bb47
  %v32 = extractvalue { i32, i32 } %v393, 1
  %v33 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v34 = load ptr, ptr %v33, align 8
  %v35 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v34, i32 0, i32 1
  %v36 = load i32, ptr %v35, align 4
  %v37 = icmp eq i32 %v36, 0
  %v38 = xor i1 %v37, true
  br i1 %v38, label %bb5, label %bb67

bb4:                                              ; preds = %bb46
  ret void

bb5:                                              ; preds = %bb3
  %v39 = urem i32 %v17, %v36
  %v40 = insertvalue { float, float, float, float } undef, float 0.000000e+00, 0
  %v41 = insertvalue { float, float, float, float } %v40, float 0.000000e+00, 1
  %v42 = insertvalue { float, float, float, float } %v41, float 0.000000e+00, 2
  %v43 = insertvalue { float, float, float, float } %v42, float 0.000000e+00, 3
  %v44 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  store { float, float, float, float } %v43, ptr %v44, align 4
  %v45 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  store { float, float, float, float } %v43, ptr %v45, align 4
  %v46 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  store { float, float, float, float } %v43, ptr %v46, align 4
  %v47 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  store { float, float, float, float } %v43, ptr %v47, align 4
  br label %bb6

bb6:                                              ; preds = %bb65, %bb5
  %v48 = phi i32 [ 0, %bb5 ], [ %v472, %bb65 ]
  %v49 = icmp ult i32 %v48, %v376
  %v50 = xor i1 %v49, true
  br i1 %v50, label %bb25, label %bb7

bb7:                                              ; preds = %bb6
  br label %bb8

bb8:                                              ; preds = %bb13, %bb7
  %v51 = phi i32 [ %v362, %bb7 ], [ %v97, %bb13 ]
  %v52 = icmp ult i32 %v51, 1024
  %v53 = xor i1 %v52, true
  br i1 %v53, label %bb14, label %bb9

bb9:                                              ; preds = %bb8
  %v54 = udiv i32 %v51, 16
  %v55 = urem i32 %v51, 16
  %v56 = add i32 %v363, %v54
  %v57 = add i32 %v48, %v55
  %v58 = icmp ult i32 %v56, %v368
  %v59 = xor i1 %v58, true
  br i1 %v59, label %bb12, label %bb10

bb10:                                             ; preds = %bb9
  %v60 = icmp ult i32 %v57, %v376
  %v61 = xor i1 %v60, true
  br i1 %v61, label %bb12, label %bb11

bb11:                                             ; preds = %bb10
  %v62 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v63 = load { ptr, i64 }, ptr %v62, align 8
  %v64 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v65 = load ptr, ptr %v64, align 8
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v65, i32 0, i32 4
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v32, %v67
  %v69 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v65, i32 0, i32 5
  %v70 = load i32, ptr %v69, align 4
  %v71 = mul i32 %v39, %v70
  %v72 = add i32 %v68, %v71
  %v73 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v65, i32 0, i32 6
  %v74 = load i32, ptr %v73, align 4
  %v75 = mul i32 %v56, %v74
  %v76 = add i32 %v72, %v75
  %v77 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v65, i32 0, i32 7
  %v78 = load i32, ptr %v77, align 4
  %v79 = mul i32 %v57, %v78
  %v80 = add i32 %v76, %v79
  %v81 = zext i32 %v80 to i64
  %v82 = extractvalue { ptr, i64 } %v63, 1
  %v83 = icmp ult i64 %v81, %v82
  %v84 = extractvalue { ptr, i64 } %v63, 0
  %v85 = getelementptr inbounds float, ptr %v84, i64 %v81
  %v86 = load float, ptr %v85, align 4
  br label %bb13

bb12:                                             ; preds = %bb10, %bb9
  br label %bb13

bb13:                                             ; preds = %bb12, %bb11
  %v87 = phi float [ %v86, %bb11 ], [ 0.000000e+00, %bb12 ]
  %v88 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v89 = load ptr, ptr %v88, align 8
  %v90 = mul i32 %v54, 17
  %v91 = add i32 %v90, %v55
  %v92 = zext i32 %v91 to i64
  %v93 = insertvalue { ptr, i64 } undef, ptr %v89, 0
  %v94 = insertvalue { ptr, i64 } %v93, i64 1088, 1
  %v95 = extractvalue { ptr, i64 } %v94, 0
  %v96 = getelementptr inbounds float, ptr %v95, i64 %v92
  store float %v87, ptr %v96, align 4
  %v97 = add i32 %v51, 256
  br label %bb8

bb14:                                             ; preds = %bb8
  br label %bb15

bb15:                                             ; preds = %bb20, %bb14
  %v98 = phi i32 [ %v362, %bb14 ], [ %v144, %bb20 ]
  %v99 = icmp ult i32 %v98, 1024
  %v100 = xor i1 %v99, true
  br i1 %v100, label %bb21, label %bb16

bb16:                                             ; preds = %bb15
  %v101 = udiv i32 %v98, 64
  %v102 = urem i32 %v98, 64
  %v103 = add i32 %v48, %v101
  %v104 = add i32 %v364, %v102
  %v105 = icmp ult i32 %v103, %v376
  %v106 = xor i1 %v105, true
  br i1 %v106, label %bb19, label %bb17

bb17:                                             ; preds = %bb16
  %v107 = icmp ult i32 %v104, %v372
  %v108 = xor i1 %v107, true
  br i1 %v108, label %bb19, label %bb18

bb18:                                             ; preds = %bb17
  %v109 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 6
  %v110 = load { ptr, i64 }, ptr %v109, align 8
  %v111 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 7
  %v112 = load ptr, ptr %v111, align 8
  %v113 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 4
  %v114 = load i32, ptr %v113, align 4
  %v115 = mul i32 %v32, %v114
  %v116 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 5
  %v117 = load i32, ptr %v116, align 4
  %v118 = mul i32 %v39, %v117
  %v119 = add i32 %v115, %v118
  %v120 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 6
  %v121 = load i32, ptr %v120, align 4
  %v122 = mul i32 %v103, %v121
  %v123 = add i32 %v119, %v122
  %v124 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v112, i32 0, i32 7
  %v125 = load i32, ptr %v124, align 4
  %v126 = mul i32 %v104, %v125
  %v127 = add i32 %v123, %v126
  %v128 = zext i32 %v127 to i64
  %v129 = extractvalue { ptr, i64 } %v110, 1
  %v130 = icmp ult i64 %v128, %v129
  %v131 = extractvalue { ptr, i64 } %v110, 0
  %v132 = getelementptr inbounds float, ptr %v131, i64 %v128
  %v133 = load float, ptr %v132, align 4
  br label %bb20

bb19:                                             ; preds = %bb17, %bb16
  br label %bb20

bb20:                                             ; preds = %bb19, %bb18
  %v134 = phi float [ %v133, %bb18 ], [ 0.000000e+00, %bb19 ]
  %v135 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 8
  %v136 = load ptr, ptr %v135, align 8
  %v137 = mul i32 %v101, 65
  %v138 = add i32 %v137, %v102
  %v139 = zext i32 %v138 to i64
  %v140 = insertvalue { ptr, i64 } undef, ptr %v136, 0
  %v141 = insertvalue { ptr, i64 } %v140, i64 1040, 1
  %v142 = extractvalue { ptr, i64 } %v141, 0
  %v143 = getelementptr inbounds float, ptr %v142, i64 %v139
  store float %v134, ptr %v143, align 4
  %v144 = add i32 %v98, 256
  br label %bb15

bb21:                                             ; preds = %bb15
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb48

bb22:                                             ; preds = %bb64, %bb48
  %v146 = phi i32 [ 0, %bb48 ], [ %v471, %bb64 ]
  %v147 = icmp ult i32 %v146, 16
  %v148 = xor i1 %v147, true
  br i1 %v148, label %bb24, label %bb23

bb23:                                             ; preds = %bb22
  %v149 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v150 = load ptr, ptr %v149, align 8
  %v151 = bitcast ptr %v150 to ptr
  %v152 = mul i32 %v398, 17
  %v153 = add i32 %v152, %v146
  %v154 = zext i32 %v153 to i64
  %v155 = insertvalue { ptr, i64 } undef, ptr %v151, 0
  %v156 = insertvalue { ptr, i64 } %v155, i64 1088, 1
  %v157 = icmp ult i64 %v154, 1088
  %v158 = extractvalue { ptr, i64 } %v156, 0
  %v159 = getelementptr inbounds float, ptr %v158, i64 %v154
  %v160 = load float, ptr %v159, align 4
  %v161 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v162 = load ptr, ptr %v161, align 8
  %v163 = bitcast ptr %v162 to ptr
  %v164 = add i32 %v398, 1
  %v165 = mul i32 %v164, 17
  %v166 = add i32 %v165, %v146
  %v167 = zext i32 %v166 to i64
  %v168 = insertvalue { ptr, i64 } undef, ptr %v163, 0
  %v169 = insertvalue { ptr, i64 } %v168, i64 1088, 1
  %v170 = icmp ult i64 %v167, 1088
  %v171 = extractvalue { ptr, i64 } %v169, 0
  %v172 = getelementptr inbounds float, ptr %v171, i64 %v167
  %v173 = load float, ptr %v172, align 4
  %v174 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v175 = load ptr, ptr %v174, align 8
  %v176 = bitcast ptr %v175 to ptr
  %v177 = add i32 %v398, 2
  %v178 = mul i32 %v177, 17
  %v179 = add i32 %v178, %v146
  %v180 = zext i32 %v179 to i64
  %v181 = insertvalue { ptr, i64 } undef, ptr %v176, 0
  %v182 = insertvalue { ptr, i64 } %v181, i64 1088, 1
  %v183 = icmp ult i64 %v180, 1088
  %v184 = extractvalue { ptr, i64 } %v182, 0
  %v185 = getelementptr inbounds float, ptr %v184, i64 %v180
  %v186 = load float, ptr %v185, align 4
  %v187 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v188 = load ptr, ptr %v187, align 8
  %v189 = bitcast ptr %v188 to ptr
  %v190 = add i32 %v398, 3
  %v191 = mul i32 %v190, 17
  %v192 = add i32 %v191, %v146
  %v193 = zext i32 %v192 to i64
  %v194 = insertvalue { ptr, i64 } undef, ptr %v189, 0
  %v195 = insertvalue { ptr, i64 } %v194, i64 1088, 1
  %v196 = icmp ult i64 %v193, 1088
  %v197 = extractvalue { ptr, i64 } %v195, 0
  %v198 = getelementptr inbounds float, ptr %v197, i64 %v193
  %v199 = load float, ptr %v198, align 4
  %v200 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 8
  %v201 = load ptr, ptr %v200, align 8
  %v202 = bitcast ptr %v201 to ptr
  %v203 = mul i32 %v146, 65
  %v204 = add i32 %v203, %v399
  %v205 = zext i32 %v204 to i64
  %v206 = insertvalue { ptr, i64 } undef, ptr %v202, 0
  %v207 = insertvalue { ptr, i64 } %v206, i64 1040, 1
  %v208 = icmp ult i64 %v205, 1040
  %v209 = extractvalue { ptr, i64 } %v207, 0
  %v210 = getelementptr inbounds float, ptr %v209, i64 %v205
  %v211 = load float, ptr %v210, align 4
  %v212 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 8
  %v213 = load ptr, ptr %v212, align 8
  %v214 = bitcast ptr %v213 to ptr
  %v215 = mul i32 %v146, 65
  %v216 = add i32 %v215, %v399
  %v217 = add i32 %v216, 1
  %v218 = zext i32 %v217 to i64
  %v219 = insertvalue { ptr, i64 } undef, ptr %v214, 0
  %v220 = insertvalue { ptr, i64 } %v219, i64 1040, 1
  %v221 = icmp ult i64 %v218, 1040
  %v222 = extractvalue { ptr, i64 } %v220, 0
  %v223 = getelementptr inbounds float, ptr %v222, i64 %v218
  %v224 = load float, ptr %v223, align 4
  %v225 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 8
  %v226 = load ptr, ptr %v225, align 8
  %v227 = bitcast ptr %v226 to ptr
  %v228 = mul i32 %v146, 65
  %v229 = add i32 %v228, %v399
  %v230 = add i32 %v229, 2
  %v231 = zext i32 %v230 to i64
  %v232 = insertvalue { ptr, i64 } undef, ptr %v227, 0
  %v233 = insertvalue { ptr, i64 } %v232, i64 1040, 1
  %v234 = icmp ult i64 %v231, 1040
  %v235 = extractvalue { ptr, i64 } %v233, 0
  %v236 = getelementptr inbounds float, ptr %v235, i64 %v231
  %v237 = load float, ptr %v236, align 4
  %v238 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 8
  %v239 = load ptr, ptr %v238, align 8
  %v240 = bitcast ptr %v239 to ptr
  %v241 = mul i32 %v146, 65
  %v242 = add i32 %v241, %v399
  %v243 = add i32 %v242, 3
  %v244 = zext i32 %v243 to i64
  %v245 = insertvalue { ptr, i64 } undef, ptr %v240, 0
  %v246 = insertvalue { ptr, i64 } %v245, i64 1040, 1
  %v247 = icmp ult i64 %v244, 1040
  %v248 = extractvalue { ptr, i64 } %v246, 0
  %v249 = getelementptr inbounds float, ptr %v248, i64 %v244
  %v250 = load float, ptr %v249, align 4
  %v251 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  %v252 = getelementptr inbounds { float, float, float, float }, ptr %v251, i32 0, i32 0
  %v253 = load float, ptr %v252, align 4
  %v254 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  %v255 = getelementptr inbounds { float, float, float, float }, ptr %v254, i32 0, i32 1
  %v256 = load float, ptr %v255, align 4
  %v257 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  %v258 = getelementptr inbounds { float, float, float, float }, ptr %v257, i32 0, i32 2
  %v259 = load float, ptr %v258, align 4
  %v260 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  %v261 = getelementptr inbounds { float, float, float, float }, ptr %v260, i32 0, i32 3
  %v262 = load float, ptr %v261, align 4
  %v263 = call float @__nv_fmaf(float %v211, float %v160, float %v253) #0
  br label %bb49

bb24:                                             ; preds = %bb22
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb65

bb25:                                             ; preds = %bb6
  %v265 = mul i32 %v358, 4
  %v266 = add i32 %v363, %v265
  %v267 = mul i32 %v356, 4
  %v268 = add i32 %v364, %v267
  br label %bb26

bb26:                                             ; preds = %bb36, %bb25
  %v269 = phi i32 [ 0, %bb25 ], [ %v323, %bb36 ]
  %v270 = icmp ult i32 %v269, 4
  %v271 = xor i1 %v270, true
  br i1 %v271, label %bb37, label %bb27

bb27:                                             ; preds = %bb26
  %v272 = add i32 %v266, %v269
  %v273 = icmp ult i32 %v272, %v368
  %v274 = xor i1 %v273, true
  br i1 %v274, label %bb36, label %bb28

bb28:                                             ; preds = %bb27
  %v275 = zext i32 %v269 to i64
  %v276 = icmp ult i64 %v275, 4
  br i1 %v276, label %bb29, label %bb68

bb29:                                             ; preds = %bb28
  %v277 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 %v275
  %v278 = getelementptr inbounds { float, float, float, float }, ptr %v277, i32 0, i32 0
  %v279 = load float, ptr %v278, align 4
  %v280 = getelementptr inbounds { float, float, float, float }, ptr %v277, i32 0, i32 1
  %v281 = load float, ptr %v280, align 4
  %v282 = getelementptr inbounds { float, float, float, float }, ptr %v277, i32 0, i32 2
  %v283 = load float, ptr %v282, align 4
  %v284 = getelementptr inbounds { float, float, float, float }, ptr %v277, i32 0, i32 3
  %v285 = load float, ptr %v284, align 4
  %v286 = getelementptr inbounds [4 x float], ptr %v11, i32 0, i64 0
  store float %v279, ptr %v286, align 4
  %v287 = getelementptr inbounds [4 x float], ptr %v11, i32 0, i64 1
  store float %v281, ptr %v287, align 4
  %v288 = getelementptr inbounds [4 x float], ptr %v11, i32 0, i64 2
  store float %v283, ptr %v288, align 4
  %v289 = getelementptr inbounds [4 x float], ptr %v11, i32 0, i64 3
  store float %v285, ptr %v289, align 4
  br label %bb30

bb30:                                             ; preds = %bb34, %bb29
  %v290 = phi i32 [ 0, %bb29 ], [ %v322, %bb34 ]
  %v291 = icmp ult i32 %v290, 4
  %v292 = xor i1 %v291, true
  br i1 %v292, label %bb35, label %bb31

bb31:                                             ; preds = %bb30
  %v293 = add i32 %v268, %v290
  %v294 = icmp ult i32 %v293, %v372
  %v295 = xor i1 %v294, true
  br i1 %v295, label %bb34, label %bb32

bb32:                                             ; preds = %bb31
  %v296 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v297 = load ptr, ptr %v296, align 8
  %v298 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v297, i32 0, i32 4
  %v299 = load i32, ptr %v298, align 4
  %v300 = mul i32 %v32, %v299
  %v301 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v297, i32 0, i32 5
  %v302 = load i32, ptr %v301, align 4
  %v303 = mul i32 %v39, %v302
  %v304 = add i32 %v300, %v303
  %v305 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v297, i32 0, i32 6
  %v306 = load i32, ptr %v305, align 4
  %v307 = mul i32 %v272, %v306
  %v308 = add i32 %v304, %v307
  %v309 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v297, i32 0, i32 7
  %v310 = load i32, ptr %v309, align 4
  %v311 = mul i32 %v293, %v310
  %v312 = add i32 %v308, %v311
  %v313 = zext i32 %v312 to i64
  %v314 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 9
  %v315 = load { ptr, i64 }, ptr %v314, align 8
  %v316 = zext i32 %v290 to i64
  %v317 = icmp ult i64 %v316, 4
  br i1 %v317, label %bb33, label %bb69

bb33:                                             ; preds = %bb32
  %v318 = getelementptr inbounds [4 x float], ptr %v11, i32 0, i64 %v316
  %v319 = load float, ptr %v318, align 4
  %v320 = extractvalue { ptr, i64 } %v315, 0
  %v321 = getelementptr inbounds float, ptr %v320, i64 %v313
  store float %v319, ptr %v321, align 4
  br label %bb34

bb34:                                             ; preds = %bb33, %bb31
  %v322 = add i32 %v290, 1
  br label %bb30

bb35:                                             ; preds = %bb30
  br label %bb36

bb36:                                             ; preds = %bb35, %bb27
  %v323 = add i32 %v269, 1
  br label %bb26

bb37:                                             ; preds = %bb26
  br label %bb1

bb38:                                             ; preds = %bb0
  %v324 = extractvalue { i32, i1 } %v26, 0
  %v325 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v326 = extractvalue { i32, i1 } %v325, 1
  %v327 = xor i1 %v326, true
  br i1 %v327, label %bb39, label %bb70

bb39:                                             ; preds = %bb38
  %v328 = extractvalue { i32, i1 } %v325, 0
  %v329 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v17, i32 %v25) #0
  %v330 = extractvalue { i32, i1 } %v329, 1
  %v331 = xor i1 %v330, true
  br i1 %v331, label %bb40, label %bb71

bb40:                                             ; preds = %bb39
  %v332 = extractvalue { i32, i1 } %v329, 0
  %v333 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v334 = load ptr, ptr %v333, align 8
  %v335 = getelementptr inbounds { i32, i32, i32 }, ptr %v334, i32 0, i32 0
  %v336 = load i32, ptr %v335, align 4
  %v337 = getelementptr inbounds { i32, i32, i32 }, ptr %v334, i32 0, i32 1
  %v338 = load i32, ptr %v337, align 4
  %v339 = getelementptr inbounds { i32, i32, i32 }, ptr %v334, i32 0, i32 2
  %v340 = load i32, ptr %v339, align 4
  %v341 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v324, i32 %v336) #0
  %v342 = extractvalue { i32, i1 } %v341, 1
  %v343 = xor i1 %v342, true
  br i1 %v343, label %bb41, label %bb72

bb41:                                             ; preds = %bb40
  %v344 = extractvalue { i32, i1 } %v341, 0
  %v345 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v328, i32 %v338) #0
  %v346 = extractvalue { i32, i1 } %v345, 1
  %v347 = xor i1 %v346, true
  br i1 %v347, label %bb42, label %bb73

bb42:                                             ; preds = %bb41
  %v348 = extractvalue { i32, i1 } %v345, 0
  %v349 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v332, i32 %v340) #0
  %v350 = extractvalue { i32, i1 } %v349, 1
  %v351 = xor i1 %v350, true
  br i1 %v351, label %bb43, label %bb74

bb43:                                             ; preds = %bb42
  %v352 = extractvalue { i32, i1 } %v349, 0
  %v353 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v354 = load ptr, ptr %v353, align 8
  %v355 = getelementptr inbounds { i32, i32, i32 }, ptr %v354, i32 0, i32 0
  %v356 = load i32, ptr %v355, align 4
  %v357 = getelementptr inbounds { i32, i32, i32 }, ptr %v354, i32 0, i32 1
  %v358 = load i32, ptr %v357, align 4
  %v359 = getelementptr inbounds { i32, i32, i32 }, ptr %v354, i32 0, i32 2
  %v360 = load i32, ptr %v359, align 4
  %v361 = mul i32 %v358, 16
  %v362 = add i32 %v361, %v356
  %v363 = mul i32 %v15, 64
  %v364 = mul i32 %v13, 64
  %v365 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v366 = load ptr, ptr %v365, align 8
  %v367 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v366, i32 0, i32 2
  %v368 = load i32, ptr %v367, align 4
  %v369 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v370 = load ptr, ptr %v369, align 8
  %v371 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v370, i32 0, i32 3
  %v372 = load i32, ptr %v371, align 4
  %v373 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v374 = load ptr, ptr %v373, align 8
  %v375 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v374, i32 0, i32 3
  %v376 = load i32, ptr %v375, align 4
  %v377 = getelementptr inbounds { ptr, ptr, ptr, ptr, { ptr, i64 }, ptr, { ptr, i64 }, ptr, ptr, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v378 = load ptr, ptr %v377, align 8
  %v379 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v378, i32 0, i32 0
  %v380 = load i32, ptr %v379, align 4
  br label %bb1

bb44:                                             ; preds = %bb1
  %v381 = add i32 %v29, 1
  %v382 = insertvalue { i32, i32 } undef, i32 1, 0
  %v383 = insertvalue { i32, i32 } %v382, i32 %v29, 1
  %v384 = extractvalue { i32, i32 } %v383, 0
  %v385 = extractvalue { i32, i32 } %v383, 1
  br label %bb46

bb45:                                             ; preds = %bb1
  %v386 = insertvalue { i32, i32 } undef, i32 0, 0
  %v387 = extractvalue { i32, i32 } %v386, 0
  %v388 = extractvalue { i32, i32 } %v386, 1
  br label %bb46

bb46:                                             ; preds = %bb45, %bb44
  %v389 = phi i32 [ %v381, %bb44 ], [ %v29, %bb45 ]
  %v390 = phi i32 [ %v384, %bb44 ], [ %v387, %bb45 ]
  %v391 = phi i32 [ %v385, %bb44 ], [ %v388, %bb45 ]
  %v392 = insertvalue { i32, i32 } undef, i32 %v390, 0
  %v393 = insertvalue { i32, i32 } %v392, i32 %v391, 1
  %v394 = extractvalue { i32, i32 } %v393, 0
  %v395 = zext i32 %v394 to i64
  %v396 = icmp eq i64 %v395, 0
  br i1 %v396, label %bb4, label %bb47

bb47:                                             ; preds = %bb46
  %v397 = icmp eq i64 %v395, 1
  br i1 %v397, label %bb3, label %bb2

bb48:                                             ; preds = %bb21
  %v398 = mul i32 %v358, 4
  %v399 = mul i32 %v356, 4
  br label %bb22

bb49:                                             ; preds = %bb23
  %v400 = call float @__nv_fmaf(float %v224, float %v160, float %v256) #0
  br label %bb50

bb50:                                             ; preds = %bb49
  %v401 = call float @__nv_fmaf(float %v237, float %v160, float %v259) #0
  br label %bb51

bb51:                                             ; preds = %bb50
  %v402 = call float @__nv_fmaf(float %v250, float %v160, float %v262) #0
  br label %bb52

bb52:                                             ; preds = %bb51
  %v403 = insertvalue { float, float, float, float } undef, float %v263, 0
  %v404 = insertvalue { float, float, float, float } %v403, float %v400, 1
  %v405 = insertvalue { float, float, float, float } %v404, float %v401, 2
  %v406 = insertvalue { float, float, float, float } %v405, float %v402, 3
  %v407 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 0
  store { float, float, float, float } %v406, ptr %v407, align 4
  %v408 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  %v409 = getelementptr inbounds { float, float, float, float }, ptr %v408, i32 0, i32 0
  %v410 = load float, ptr %v409, align 4
  %v411 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  %v412 = getelementptr inbounds { float, float, float, float }, ptr %v411, i32 0, i32 1
  %v413 = load float, ptr %v412, align 4
  %v414 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  %v415 = getelementptr inbounds { float, float, float, float }, ptr %v414, i32 0, i32 2
  %v416 = load float, ptr %v415, align 4
  %v417 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  %v418 = getelementptr inbounds { float, float, float, float }, ptr %v417, i32 0, i32 3
  %v419 = load float, ptr %v418, align 4
  %v420 = call float @__nv_fmaf(float %v211, float %v173, float %v410) #0
  br label %bb53

bb53:                                             ; preds = %bb52
  %v421 = call float @__nv_fmaf(float %v224, float %v173, float %v413) #0
  br label %bb54

bb54:                                             ; preds = %bb53
  %v422 = call float @__nv_fmaf(float %v237, float %v173, float %v416) #0
  br label %bb55

bb55:                                             ; preds = %bb54
  %v423 = call float @__nv_fmaf(float %v250, float %v173, float %v419) #0
  br label %bb56

bb56:                                             ; preds = %bb55
  %v424 = insertvalue { float, float, float, float } undef, float %v420, 0
  %v425 = insertvalue { float, float, float, float } %v424, float %v421, 1
  %v426 = insertvalue { float, float, float, float } %v425, float %v422, 2
  %v427 = insertvalue { float, float, float, float } %v426, float %v423, 3
  %v428 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 1
  store { float, float, float, float } %v427, ptr %v428, align 4
  %v429 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  %v430 = getelementptr inbounds { float, float, float, float }, ptr %v429, i32 0, i32 0
  %v431 = load float, ptr %v430, align 4
  %v432 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  %v433 = getelementptr inbounds { float, float, float, float }, ptr %v432, i32 0, i32 1
  %v434 = load float, ptr %v433, align 4
  %v435 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  %v436 = getelementptr inbounds { float, float, float, float }, ptr %v435, i32 0, i32 2
  %v437 = load float, ptr %v436, align 4
  %v438 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  %v439 = getelementptr inbounds { float, float, float, float }, ptr %v438, i32 0, i32 3
  %v440 = load float, ptr %v439, align 4
  %v441 = call float @__nv_fmaf(float %v211, float %v186, float %v431) #0
  br label %bb57

bb57:                                             ; preds = %bb56
  %v442 = call float @__nv_fmaf(float %v224, float %v186, float %v434) #0
  br label %bb58

bb58:                                             ; preds = %bb57
  %v443 = call float @__nv_fmaf(float %v237, float %v186, float %v437) #0
  br label %bb59

bb59:                                             ; preds = %bb58
  %v444 = call float @__nv_fmaf(float %v250, float %v186, float %v440) #0
  br label %bb60

bb60:                                             ; preds = %bb59
  %v445 = insertvalue { float, float, float, float } undef, float %v441, 0
  %v446 = insertvalue { float, float, float, float } %v445, float %v442, 1
  %v447 = insertvalue { float, float, float, float } %v446, float %v443, 2
  %v448 = insertvalue { float, float, float, float } %v447, float %v444, 3
  %v449 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 2
  store { float, float, float, float } %v448, ptr %v449, align 4
  %v450 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  %v451 = getelementptr inbounds { float, float, float, float }, ptr %v450, i32 0, i32 0
  %v452 = load float, ptr %v451, align 4
  %v453 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  %v454 = getelementptr inbounds { float, float, float, float }, ptr %v453, i32 0, i32 1
  %v455 = load float, ptr %v454, align 4
  %v456 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  %v457 = getelementptr inbounds { float, float, float, float }, ptr %v456, i32 0, i32 2
  %v458 = load float, ptr %v457, align 4
  %v459 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  %v460 = getelementptr inbounds { float, float, float, float }, ptr %v459, i32 0, i32 3
  %v461 = load float, ptr %v460, align 4
  %v462 = call float @__nv_fmaf(float %v211, float %v199, float %v452) #0
  br label %bb61

bb61:                                             ; preds = %bb60
  %v463 = call float @__nv_fmaf(float %v224, float %v199, float %v455) #0
  br label %bb62

bb62:                                             ; preds = %bb61
  %v464 = call float @__nv_fmaf(float %v237, float %v199, float %v458) #0
  br label %bb63

bb63:                                             ; preds = %bb62
  %v465 = call float @__nv_fmaf(float %v250, float %v199, float %v461) #0
  br label %bb64

bb64:                                             ; preds = %bb63
  %v466 = insertvalue { float, float, float, float } undef, float %v462, 0
  %v467 = insertvalue { float, float, float, float } %v466, float %v463, 1
  %v468 = insertvalue { float, float, float, float } %v467, float %v464, 2
  %v469 = insertvalue { float, float, float, float } %v468, float %v465, 3
  %v470 = getelementptr inbounds [4 x { float, float, float, float }], ptr %v10, i32 0, i64 3
  store { float, float, float, float } %v469, ptr %v470, align 4
  %v471 = add i32 %v146, 1
  br label %bb22

bb65:                                             ; preds = %bb24
  %v472 = add i32 %v48, 16
  br label %bb6

bb66:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb67:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb68:                                             ; preds = %bb28
  call void @llvm.trap() #0
  unreachable

bb69:                                             ; preds = %bb32
  call void @llvm.trap() #0
  unreachable

bb70:                                             ; preds = %bb38
  call void @llvm.trap() #0
  unreachable

bb71:                                             ; preds = %bb39
  call void @llvm.trap() #0
  unreachable

bb72:                                             ; preds = %bb40
  call void @llvm.trap() #0
  unreachable

bb73:                                             ; preds = %bb41
  call void @llvm.trap() #0
  unreachable

bb74:                                             ; preds = %bb42
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg4gemm87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gemm_naive_cuda_entry_7c653b54ed65ef8f0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb11, label %bb25

bb1:                                              ; preds = %bb16
  br label %bb10

bb2:                                              ; preds = %bb16
  %v27 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v28 = load ptr, ptr %v27, align 8
  %v29 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v28, i32 0, i32 0
  %v30 = load i32, ptr %v29, align 4
  br label %bb3

bb3:                                              ; preds = %bb9, %bb2
  %v31 = phi i32 [ 0, %bb2 ], [ %v161, %bb9 ]
  %v32 = icmp ult i32 %v31, %v30
  %v33 = xor i1 %v32, true
  br i1 %v33, label %bb18, label %bb17

bb4:                                              ; preds = %bb24, %bb20
  unreachable

bb5:                                              ; preds = %bb20
  %v34 = extractvalue { i32, i32 } %v165, 1
  %v35 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v36 = load ptr, ptr %v35, align 8
  %v37 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v36, i32 0, i32 3
  %v38 = load i32, ptr %v37, align 4
  br label %bb7

bb6:                                              ; preds = %bb19
  br label %bb10

bb7:                                              ; preds = %bb8, %bb5
  %v39 = phi float [ 0.000000e+00, %bb5 ], [ %v95, %bb8 ]
  %v40 = phi i32 [ 0, %bb5 ], [ %v178, %bb8 ]
  %v41 = icmp ult i32 %v40, %v38
  %v42 = xor i1 %v41, true
  br i1 %v42, label %bb22, label %bb21

bb8:                                              ; preds = %bb24
  %v43 = extractvalue { i32, i32 } %v182, 1
  %v44 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v45 = load ptr, ptr %v44, align 8
  %v46 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v45, i32 0, i32 4
  %v47 = load i32, ptr %v46, align 4
  %v48 = mul i32 %v34, %v47
  %v49 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v45, i32 0, i32 5
  %v50 = load i32, ptr %v49, align 4
  %v51 = mul i32 %v146, %v50
  %v52 = add i32 %v48, %v51
  %v53 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v45, i32 0, i32 6
  %v54 = load i32, ptr %v53, align 4
  %v55 = mul i32 %v142, %v54
  %v56 = add i32 %v52, %v55
  %v57 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v45, i32 0, i32 7
  %v58 = load i32, ptr %v57, align 4
  %v59 = mul i32 %v43, %v58
  %v60 = add i32 %v56, %v59
  %v61 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v62 = load ptr, ptr %v61, align 8
  %v63 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 4
  %v64 = load i32, ptr %v63, align 4
  %v65 = mul i32 %v34, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 5
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v146, %v67
  %v69 = add i32 %v65, %v68
  %v70 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 6
  %v71 = load i32, ptr %v70, align 4
  %v72 = mul i32 %v43, %v71
  %v73 = add i32 %v69, %v72
  %v74 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v62, i32 0, i32 7
  %v75 = load i32, ptr %v74, align 4
  %v76 = mul i32 %v138, %v75
  %v77 = add i32 %v73, %v76
  %v78 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v79 = load { ptr, i64 }, ptr %v78, align 8
  %v80 = zext i32 %v60 to i64
  %v81 = extractvalue { ptr, i64 } %v79, 1
  %v82 = icmp ult i64 %v80, %v81
  %v83 = extractvalue { ptr, i64 } %v79, 0
  %v84 = getelementptr inbounds float, ptr %v83, i64 %v80
  %v85 = load float, ptr %v84, align 4
  %v86 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 6
  %v87 = load { ptr, i64 }, ptr %v86, align 8
  %v88 = zext i32 %v77 to i64
  %v89 = extractvalue { ptr, i64 } %v87, 1
  %v90 = icmp ult i64 %v88, %v89
  %v91 = extractvalue { ptr, i64 } %v87, 0
  %v92 = getelementptr inbounds float, ptr %v91, i64 %v88
  %v93 = load float, ptr %v92, align 4
  %v94 = fmul contract float %v85, %v93
  %v95 = fadd contract float %v39, %v94
  br label %bb7

bb9:                                              ; preds = %bb23
  %v96 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v97 = load ptr, ptr %v96, align 8
  %v98 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v97, i32 0, i32 4
  %v99 = load i32, ptr %v98, align 4
  %v100 = mul i32 %v34, %v99
  %v101 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v97, i32 0, i32 5
  %v102 = load i32, ptr %v101, align 4
  %v103 = mul i32 %v146, %v102
  %v104 = add i32 %v100, %v103
  %v105 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v97, i32 0, i32 6
  %v106 = load i32, ptr %v105, align 4
  %v107 = mul i32 %v142, %v106
  %v108 = add i32 %v104, %v107
  %v109 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v97, i32 0, i32 7
  %v110 = load i32, ptr %v109, align 4
  %v111 = mul i32 %v138, %v110
  %v112 = add i32 %v108, %v111
  %v113 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 7
  %v114 = load { ptr, i64 }, ptr %v113, align 8
  %v115 = zext i32 %v112 to i64
  %v116 = extractvalue { ptr, i64 } %v114, 0
  %v117 = getelementptr inbounds float, ptr %v116, i64 %v115
  store float %v39, ptr %v117, align 4
  br label %bb3

bb10:                                             ; preds = %bb6, %bb1
  ret void

bb11:                                             ; preds = %bb0
  %v118 = extractvalue { i32, i1 } %v24, 0
  %v119 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v120 = extractvalue { i32, i1 } %v119, 1
  %v121 = xor i1 %v120, true
  br i1 %v121, label %bb12, label %bb26

bb12:                                             ; preds = %bb11
  %v122 = extractvalue { i32, i1 } %v119, 0
  %v123 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v124 = extractvalue { i32, i1 } %v123, 1
  %v125 = xor i1 %v124, true
  br i1 %v125, label %bb13, label %bb27

bb13:                                             ; preds = %bb12
  %v126 = extractvalue { i32, i1 } %v123, 0
  %v127 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v128 = load ptr, ptr %v127, align 8
  %v129 = getelementptr inbounds { i32, i32, i32 }, ptr %v128, i32 0, i32 0
  %v130 = load i32, ptr %v129, align 4
  %v131 = getelementptr inbounds { i32, i32, i32 }, ptr %v128, i32 0, i32 1
  %v132 = load i32, ptr %v131, align 4
  %v133 = getelementptr inbounds { i32, i32, i32 }, ptr %v128, i32 0, i32 2
  %v134 = load i32, ptr %v133, align 4
  %v135 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v118, i32 %v130) #0
  %v136 = extractvalue { i32, i1 } %v135, 1
  %v137 = xor i1 %v136, true
  br i1 %v137, label %bb14, label %bb28

bb14:                                             ; preds = %bb13
  %v138 = extractvalue { i32, i1 } %v135, 0
  %v139 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v122, i32 %v132) #0
  %v140 = extractvalue { i32, i1 } %v139, 1
  %v141 = xor i1 %v140, true
  br i1 %v141, label %bb15, label %bb29

bb15:                                             ; preds = %bb14
  %v142 = extractvalue { i32, i1 } %v139, 0
  %v143 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v126, i32 %v134) #0
  %v144 = extractvalue { i32, i1 } %v143, 1
  %v145 = xor i1 %v144, true
  br i1 %v145, label %bb16, label %bb30

bb16:                                             ; preds = %bb15
  %v146 = extractvalue { i32, i1 } %v143, 0
  %v147 = getelementptr inbounds { ptr, ptr, ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v148 = load ptr, ptr %v147, align 8
  %v149 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v148, i32 0, i32 3
  %v150 = load i32, ptr %v149, align 4
  %v151 = icmp uge i32 %v138, %v150
  %v152 = xor i1 %v151, true
  br i1 %v152, label %bb2, label %bb1

bb17:                                             ; preds = %bb3
  %v153 = add i32 %v31, 1
  %v154 = insertvalue { i32, i32 } undef, i32 1, 0
  %v155 = insertvalue { i32, i32 } %v154, i32 %v31, 1
  %v156 = extractvalue { i32, i32 } %v155, 0
  %v157 = extractvalue { i32, i32 } %v155, 1
  br label %bb19

bb18:                                             ; preds = %bb3
  %v158 = insertvalue { i32, i32 } undef, i32 0, 0
  %v159 = extractvalue { i32, i32 } %v158, 0
  %v160 = extractvalue { i32, i32 } %v158, 1
  br label %bb19

bb19:                                             ; preds = %bb18, %bb17
  %v161 = phi i32 [ %v153, %bb17 ], [ %v31, %bb18 ]
  %v162 = phi i32 [ %v156, %bb17 ], [ %v159, %bb18 ]
  %v163 = phi i32 [ %v157, %bb17 ], [ %v160, %bb18 ]
  %v164 = insertvalue { i32, i32 } undef, i32 %v162, 0
  %v165 = insertvalue { i32, i32 } %v164, i32 %v163, 1
  %v166 = extractvalue { i32, i32 } %v165, 0
  %v167 = zext i32 %v166 to i64
  %v168 = icmp eq i64 %v167, 0
  br i1 %v168, label %bb6, label %bb20

bb20:                                             ; preds = %bb19
  %v169 = icmp eq i64 %v167, 1
  br i1 %v169, label %bb5, label %bb4

bb21:                                             ; preds = %bb7
  %v170 = add i32 %v40, 1
  %v171 = insertvalue { i32, i32 } undef, i32 1, 0
  %v172 = insertvalue { i32, i32 } %v171, i32 %v40, 1
  %v173 = extractvalue { i32, i32 } %v172, 0
  %v174 = extractvalue { i32, i32 } %v172, 1
  br label %bb23

bb22:                                             ; preds = %bb7
  %v175 = insertvalue { i32, i32 } undef, i32 0, 0
  %v176 = extractvalue { i32, i32 } %v175, 0
  %v177 = extractvalue { i32, i32 } %v175, 1
  br label %bb23

bb23:                                             ; preds = %bb22, %bb21
  %v178 = phi i32 [ %v170, %bb21 ], [ %v40, %bb22 ]
  %v179 = phi i32 [ %v173, %bb21 ], [ %v176, %bb22 ]
  %v180 = phi i32 [ %v174, %bb21 ], [ %v177, %bb22 ]
  %v181 = insertvalue { i32, i32 } undef, i32 %v179, 0
  %v182 = insertvalue { i32, i32 } %v181, i32 %v180, 1
  %v183 = extractvalue { i32, i32 } %v182, 0
  %v184 = zext i32 %v183 to i64
  %v185 = icmp eq i64 %v184, 0
  br i1 %v185, label %bb9, label %bb24

bb24:                                             ; preds = %bb23
  %v186 = icmp eq i64 %v184, 1
  br i1 %v186, label %bb8, label %bb4

bb25:                                             ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb26:                                             ; preds = %bb11
  call void @llvm.trap() #0
  unreachable

bb27:                                             ; preds = %bb12
  call void @llvm.trap() #0
  unreachable

bb28:                                             ; preds = %bb13
  call void @llvm.trap() #0
  unreachable

bb29:                                             ; preds = %bb14
  call void @llvm.trap() #0
  unreachable

bb30:                                             ; preds = %bb15
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous99cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_with_offset_cuda_entry_730898f1e627395f0B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb2, label %bb8

bb1:                                              ; preds = %bb7
  ret void

bb2:                                              ; preds = %bb0
  %v27 = extractvalue { i32, i1 } %v24, 0
  %v28 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v29 = extractvalue { i32, i1 } %v28, 1
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb3, label %bb9

bb3:                                              ; preds = %bb2
  %v31 = extractvalue { i32, i1 } %v28, 0
  %v32 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v33 = extractvalue { i32, i1 } %v32, 1
  %v34 = xor i1 %v33, true
  br i1 %v34, label %bb4, label %bb10

bb4:                                              ; preds = %bb3
  %v35 = extractvalue { i32, i1 } %v32, 0
  %v36 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 1
  %v37 = load ptr, ptr %v36, align 8
  %v38 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 0
  %v39 = load i32, ptr %v38, align 4
  %v40 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 1
  %v41 = load i32, ptr %v40, align 4
  %v42 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 2
  %v43 = load i32, ptr %v42, align 4
  %v44 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v27, i32 %v39) #0
  %v45 = extractvalue { i32, i1 } %v44, 1
  %v46 = xor i1 %v45, true
  br i1 %v46, label %bb5, label %bb11

bb5:                                              ; preds = %bb4
  %v47 = extractvalue { i32, i1 } %v44, 0
  %v48 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v31, i32 %v41) #0
  %v49 = extractvalue { i32, i1 } %v48, 1
  %v50 = xor i1 %v49, true
  br i1 %v50, label %bb6, label %bb12

bb6:                                              ; preds = %bb5
  %v51 = extractvalue { i32, i1 } %v48, 0
  %v52 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v35, i32 %v43) #0
  %v53 = extractvalue { i32, i1 } %v52, 1
  %v54 = xor i1 %v53, true
  br i1 %v54, label %bb7, label %bb13

bb7:                                              ; preds = %bb6
  %v55 = extractvalue { i32, i1 } %v52, 0
  %v56 = insertvalue { i32, i32, i32 } undef, i32 %v47, 0
  %v57 = insertvalue { i32, i32, i32 } %v56, i32 %v51, 1
  %v58 = insertvalue { i32, i32, i32 } %v57, i32 %v55, 2
  %v59 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 2
  %v60 = load ptr, ptr %v59, align 8
  %v61 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 3
  %v62 = load { ptr, i64 }, ptr %v61, align 8
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 4
  %v64 = load { ptr, i64 }, ptr %v63, align 8
  %v65 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 }, ptr }, ptr %v7, i32 0, i32 5
  %v66 = load ptr, ptr %v65, align 8
  %v67 = load i32, ptr %v66, align 4
  %v68 = extractvalue { i32, i32, i32 } %v58, 0
  %v69 = extractvalue { i32, i32, i32 } %v58, 1
  %v70 = extractvalue { i32, i32, i32 } %v58, 2
  %v71 = extractvalue { ptr, i64 } %v62, 0
  %v72 = extractvalue { ptr, i64 } %v62, 1
  %v73 = extractvalue { ptr, i64 } %v64, 0
  %v74 = extractvalue { ptr, i64 } %v64, 1
  call void @vortx_shaders__linalg__contiguous__contiguous_impl(i32 %v68, i32 %v69, i32 %v70, ptr %v60, ptr %v71, i64 %v72, ptr %v73, i64 %v74, i32 %v67) #0
  br label %bb1

bb8:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb9:                                              ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb10:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb11:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb12:                                             ; preds = %bb5
  call void @llvm.trap() #0
  unreachable

bb13:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: alwaysinline convergent
define void @vortx_shaders__linalg__contiguous__contiguous_impl(i32 %v0, i32 %v1, i32 %v2, ptr %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7, i32 %v8) #5 {
entry:
  %v9 = insertvalue { i32, i32, i32 } undef, i32 %v0, 0
  %v10 = insertvalue { i32, i32, i32 } %v9, i32 %v1, 1
  %v11 = insertvalue { i32, i32, i32 } %v10, i32 %v2, 2
  %v12 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v5, 1
  %v14 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v15 = insertvalue { ptr, i64 } %v14, i64 %v7, 1
  br label %bb0

bb0:                                              ; preds = %entry
  %v16 = phi { i32, i32, i32 } [ %v11, %entry ]
  %v17 = phi ptr [ %v3, %entry ]
  %v18 = phi { ptr, i64 } [ %v13, %entry ]
  %v19 = phi { ptr, i64 } [ %v15, %entry ]
  %v20 = phi i32 [ %v8, %entry ]
  %v21 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v16, ptr %v21, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v21, i32 0, i32 0
  %v23 = load i32, ptr %v22, align 4
  %v24 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v25 = load i32, ptr %v24, align 4
  %v26 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v27 = load i32, ptr %v26, align 4
  %v28 = mul i32 %v25, %v27
  %v29 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v30 = load i32, ptr %v29, align 4
  %v31 = mul i32 %v28, %v30
  %v32 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 3
  %v33 = load i32, ptr %v32, align 4
  %v34 = mul i32 %v31, %v33
  br label %bb1

bb1:                                              ; preds = %bb7, %bb0
  %v35 = phi i32 [ %v23, %bb0 ], [ %v87, %bb7 ]
  %v36 = icmp uge i32 %v35, %v34
  %v37 = xor i1 %v36, true
  br i1 %v37, label %bb9, label %bb8

bb2:                                              ; preds = %bb11
  unreachable

bb3:                                              ; preds = %bb11
  %v38 = extractvalue { i32, i32 } %v91, 1
  %v39 = mul i32 %v30, %v33
  %v40 = mul i32 %v27, %v30
  %v41 = mul i32 %v40, %v33
  %v42 = icmp eq i32 %v41, 0
  %v43 = xor i1 %v42, true
  br i1 %v43, label %bb5, label %bb12

bb4:                                              ; preds = %bb10
  ret void

bb5:                                              ; preds = %bb3
  %v44 = udiv i32 %v38, %v41
  %v45 = urem i32 %v38, %v41
  %v46 = icmp eq i32 %v39, 0
  %v47 = xor i1 %v46, true
  br i1 %v47, label %bb6, label %bb13

bb6:                                              ; preds = %bb5
  %v48 = udiv i32 %v45, %v39
  %v49 = urem i32 %v38, %v39
  %v50 = icmp eq i32 %v33, 0
  %v51 = xor i1 %v50, true
  br i1 %v51, label %bb7, label %bb14

bb7:                                              ; preds = %bb6
  %v52 = udiv i32 %v49, %v33
  %v53 = urem i32 %v38, %v33
  %v54 = zext i32 %v38 to i64
  %v55 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 4
  %v56 = load i32, ptr %v55, align 4
  %v57 = mul i32 %v44, %v56
  %v58 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 5
  %v59 = load i32, ptr %v58, align 4
  %v60 = mul i32 %v48, %v59
  %v61 = add i32 %v57, %v60
  %v62 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 6
  %v63 = load i32, ptr %v62, align 4
  %v64 = mul i32 %v52, %v63
  %v65 = add i32 %v61, %v64
  %v66 = getelementptr inbounds { i32, i32, i32, i32, i32, i32, i32, i32 }, ptr %v17, i32 0, i32 7
  %v67 = load i32, ptr %v66, align 4
  %v68 = mul i32 %v53, %v67
  %v69 = add i32 %v65, %v68
  %v70 = add i32 %v20, %v69
  %v71 = zext i32 %v70 to i64
  %v72 = extractvalue { ptr, i64 } %v19, 1
  %v73 = icmp ult i64 %v71, %v72
  %v74 = extractvalue { ptr, i64 } %v19, 0
  %v75 = getelementptr inbounds i32, ptr %v74, i64 %v71
  %v76 = load i32, ptr %v75, align 4
  %v77 = extractvalue { ptr, i64 } %v18, 0
  %v78 = getelementptr inbounds i32, ptr %v77, i64 %v54
  store i32 %v76, ptr %v78, align 4
  br label %bb1

bb8:                                              ; preds = %bb1
  %v79 = insertvalue { i32, i32 } undef, i32 0, 0
  %v80 = extractvalue { i32, i32 } %v79, 0
  %v81 = extractvalue { i32, i32 } %v79, 1
  br label %bb10

bb9:                                              ; preds = %bb1
  %v82 = add i32 %v35, 8388480
  %v83 = insertvalue { i32, i32 } undef, i32 1, 0
  %v84 = insertvalue { i32, i32 } %v83, i32 %v35, 1
  %v85 = extractvalue { i32, i32 } %v84, 0
  %v86 = extractvalue { i32, i32 } %v84, 1
  br label %bb10

bb10:                                             ; preds = %bb9, %bb8
  %v87 = phi i32 [ %v35, %bb8 ], [ %v82, %bb9 ]
  %v88 = phi i32 [ %v80, %bb8 ], [ %v85, %bb9 ]
  %v89 = phi i32 [ %v81, %bb8 ], [ %v86, %bb9 ]
  %v90 = insertvalue { i32, i32 } undef, i32 %v88, 0
  %v91 = insertvalue { i32, i32 } %v90, i32 %v89, 1
  %v92 = extractvalue { i32, i32 } %v91, 0
  %v93 = zext i32 %v92 to i64
  %v94 = icmp eq i64 %v93, 0
  br i1 %v94, label %bb4, label %bb11

bb11:                                             ; preds = %bb10
  %v95 = icmp eq i64 %v93, 1
  br i1 %v95, label %bb3, label %bb2

bb12:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb13:                                             ; preds = %bb5
  call void @llvm.trap() #0
  unreachable

bb14:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: convergent
define void @_RNCNvNtNtCsblS8XiqXAbY_13vortx_shaders6linalg10contiguous87cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_contiguous_cuda_entry_6c8a092756f20c360B7_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0

bb0:                                              ; preds = %entry
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v10 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v11 = load i32, ptr %v10, align 4
  %v12 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v13 = load i32, ptr %v12, align 4
  %v14 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v15 = load i32, ptr %v14, align 4
  %v16 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v17 = load ptr, ptr %v16, align 8
  %v18 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 0
  %v19 = load i32, ptr %v18, align 4
  %v20 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 1
  %v21 = load i32, ptr %v20, align 4
  %v22 = getelementptr inbounds { i32, i32, i32 }, ptr %v17, i32 0, i32 2
  %v23 = load i32, ptr %v22, align 4
  %v24 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v11, i32 %v19) #0
  %v25 = extractvalue { i32, i1 } %v24, 1
  %v26 = xor i1 %v25, true
  br i1 %v26, label %bb2, label %bb8

bb1:                                              ; preds = %bb7
  ret void

bb2:                                              ; preds = %bb0
  %v27 = extractvalue { i32, i1 } %v24, 0
  %v28 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v13, i32 %v21) #0
  %v29 = extractvalue { i32, i1 } %v28, 1
  %v30 = xor i1 %v29, true
  br i1 %v30, label %bb3, label %bb9

bb3:                                              ; preds = %bb2
  %v31 = extractvalue { i32, i1 } %v28, 0
  %v32 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v15, i32 %v23) #0
  %v33 = extractvalue { i32, i1 } %v32, 1
  %v34 = xor i1 %v33, true
  br i1 %v34, label %bb4, label %bb10

bb4:                                              ; preds = %bb3
  %v35 = extractvalue { i32, i1 } %v32, 0
  %v36 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v37 = load ptr, ptr %v36, align 8
  %v38 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 0
  %v39 = load i32, ptr %v38, align 4
  %v40 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 1
  %v41 = load i32, ptr %v40, align 4
  %v42 = getelementptr inbounds { i32, i32, i32 }, ptr %v37, i32 0, i32 2
  %v43 = load i32, ptr %v42, align 4
  %v44 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v27, i32 %v39) #0
  %v45 = extractvalue { i32, i1 } %v44, 1
  %v46 = xor i1 %v45, true
  br i1 %v46, label %bb5, label %bb11

bb5:                                              ; preds = %bb4
  %v47 = extractvalue { i32, i1 } %v44, 0
  %v48 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v31, i32 %v41) #0
  %v49 = extractvalue { i32, i1 } %v48, 1
  %v50 = xor i1 %v49, true
  br i1 %v50, label %bb6, label %bb12

bb6:                                              ; preds = %bb5
  %v51 = extractvalue { i32, i1 } %v48, 0
  %v52 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v35, i32 %v43) #0
  %v53 = extractvalue { i32, i1 } %v52, 1
  %v54 = xor i1 %v53, true
  br i1 %v54, label %bb7, label %bb13

bb7:                                              ; preds = %bb6
  %v55 = extractvalue { i32, i1 } %v52, 0
  %v56 = insertvalue { i32, i32, i32 } undef, i32 %v47, 0
  %v57 = insertvalue { i32, i32, i32 } %v56, i32 %v51, 1
  %v58 = insertvalue { i32, i32, i32 } %v57, i32 %v55, 2
  %v59 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v60 = load ptr, ptr %v59, align 8
  %v61 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v62 = load { ptr, i64 }, ptr %v61, align 8
  %v63 = getelementptr inbounds { ptr, ptr, ptr, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v64 = load { ptr, i64 }, ptr %v63, align 8
  %v65 = extractvalue { i32, i32, i32 } %v58, 0
  %v66 = extractvalue { i32, i32, i32 } %v58, 1
  %v67 = extractvalue { i32, i32, i32 } %v58, 2
  %v68 = extractvalue { ptr, i64 } %v62, 0
  %v69 = extractvalue { ptr, i64 } %v62, 1
  %v70 = extractvalue { ptr, i64 } %v64, 0
  %v71 = extractvalue { ptr, i64 } %v64, 1
  call void @vortx_shaders__linalg__contiguous__contiguous_impl(i32 %v65, i32 %v66, i32 %v67, ptr %v60, ptr %v68, i64 %v69, ptr %v70, i64 %v71, i32 0) #0
  br label %bb1

bb8:                                              ; preds = %bb0
  call void @llvm.trap() #0
  unreachable

bb9:                                              ; preds = %bb2
  call void @llvm.trap() #0
  unreachable

bb10:                                             ; preds = %bb3
  call void @llvm.trap() #0
  unreachable

bb11:                                             ; preds = %bb4
  call void @llvm.trap() #0
  unreachable

bb12:                                             ; preds = %bb5
  call void @llvm.trap() #0
  unreachable

bb13:                                             ; preds = %bb6
  call void @llvm.trap() #0
  unreachable
}

; Function Attrs: alwaysinline nounwind
define internal float @__nv_fmaf(float %a, float %b, float %c) #6 {
  %1 = call i32 @__nvvm_reflect(ptr @.str) #8
  %2 = icmp ne i32 %1, 0
  br i1 %2, label %3, label %5

3:                                                ; preds = %0
  %4 = call float @llvm.nvvm.fma.rn.ftz.f(float %a, float %b, float %c) #8
  br label %__nv_fmaf_rn.exit

5:                                                ; preds = %0
  %6 = call float @llvm.nvvm.fma.rn.f(float %a, float %b, float %c) #8
  br label %__nv_fmaf_rn.exit

__nv_fmaf_rn.exit:                                ; preds = %3, %5
  %.0 = phi float [ %4, %3 ], [ %6, %5 ]
  ret float %.0
}

declare i32 @__nvvm_reflect(ptr) #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.ftz.f(float, float, float) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.f(float, float, float) #1

attributes #0 = { convergent }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { alwaysinline convergent }
attributes #6 = { alwaysinline nounwind "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #7 = { "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "stack-protector-buffer-size"="8" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #8 = { nounwind }

!llvm.ident = !{!0}
!nvvmir.version = !{!1}

!0 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1 = !{i32 2, i32 0}
