; ModuleID = 'builtin.module'
source_filename = "nexus_aero_shaders3d"
target datalayout = "e-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

declare i32 @llvm.nvvm.read.ptx.sreg.tid.x()
declare void @llvm.trap()
declare i32 @llvm.nvvm.read.ptx.sreg.nctaid.x()
declare i32 @llvm.nvvm.read.ptx.sreg.nctaid.y()
declare i32 @llvm.nvvm.read.ptx.sreg.nctaid.z()
declare i32 @llvm.nvvm.read.ptx.sreg.ctaid.x()
declare void @llvm.nvvm.barrier.cta.sync.aligned.all(i32) #0
declare i32 @llvm.nvvm.read.ptx.sreg.tid.y()
declare i32 @llvm.nvvm.read.ptx.sreg.tid.z()
declare i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
declare i32 @llvm.nvvm.read.ptx.sreg.ntid.y()
declare i32 @llvm.nvvm.read.ptx.sreg.ntid.z()
declare i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
declare i32 @llvm.nvvm.read.ptx.sreg.ctaid.z()

define ptx_kernel void @gpu_aero_probe_cuda_entry_8023f443f9ff91d4(ptr %v0, i64 %v1, ptr %v2, i64 %v3, ptr %v4, i64 %v5, ptr %v6, i64 %v7, ptr %v8, i64 %v9) #0 {
entry:
  %v10 = insertvalue { ptr, i64 } undef, ptr %v0, 0
  %v11 = insertvalue { ptr, i64 } %v10, i64 %v1, 1
  %v12 = insertvalue { ptr, i64 } undef, ptr %v2, 0
  %v13 = insertvalue { ptr, i64 } %v12, i64 %v3, 1
  %v14 = insertvalue { ptr, i64 } undef, ptr %v4, 0
  %v15 = insertvalue { ptr, i64 } %v14, i64 %v5, 1
  %v16 = insertvalue { ptr, i64 } undef, ptr %v6, 0
  %v17 = insertvalue { ptr, i64 } %v16, i64 %v7, 1
  %v18 = insertvalue { ptr, i64 } undef, ptr %v8, 0
  %v19 = insertvalue { ptr, i64 } %v18, i64 %v9, 1
  br label %bb0
bb0:
  %v20 = phi { ptr, i64 } [ %v11, %entry ]
  %v21 = phi { ptr, i64 } [ %v13, %entry ]
  %v22 = phi { ptr, i64 } [ %v15, %entry ]
  %v23 = phi { ptr, i64 } [ %v17, %entry ]
  %v24 = phi { ptr, i64 } [ %v19, %entry ]
  %v25 = alloca { i32, i32, i32 }, align 4
  %v26 = alloca { i32, i32, i32 }, align 4
  %v27 = alloca [3 x i32], align 4
  %v28 = alloca [3 x i32], align 4
  %v29 = alloca { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, align 8
  %v30 = call i32 @llvm.nvvm.read.ptx.sreg.tid.x() #0
  br label %bb23
bb1:
  %v31 = icmp ult i64 0, %v128
  br i1 %v31, label %bb2, label %bb35
bb2:
  %v32 = extractvalue { ptr, i64 } %v24, 0
  %v33 = getelementptr inbounds i32, ptr %v32, i64 0
  %v34 = load i32, ptr %v33, align 4
  %v35 = icmp ult i64 1, %v128
  br i1 %v35, label %bb3, label %bb36
bb3:
  %v36 = extractvalue { ptr, i64 } %v24, 0
  %v37 = getelementptr inbounds i32, ptr %v36, i64 1
  %v38 = load i32, ptr %v37, align 4
  %v39 = icmp ult i64 2, %v128
  br i1 %v39, label %bb4, label %bb37
bb4:
  %v40 = extractvalue { ptr, i64 } %v24, 0
  %v41 = getelementptr inbounds i32, ptr %v40, i64 2
  %v42 = load i32, ptr %v41, align 4
  %v43 = getelementptr inbounds [3 x i32], ptr %v27, i32 0, i64 0
  store i32 %v34, ptr %v43, align 4
  %v44 = getelementptr inbounds [3 x i32], ptr %v27, i32 0, i64 1
  store i32 %v38, ptr %v44, align 4
  %v45 = getelementptr inbounds [3 x i32], ptr %v27, i32 0, i64 2
  store i32 %v42, ptr %v45, align 4
  %v46 = load [3 x i32], ptr %v27, align 4
  %v47 = insertvalue { i32, [3 x i32] } undef, i32 1, 0
  %v48 = insertvalue { i32, [3 x i32] } %v47, [3 x i32] %v46, 1
  %v49 = extractvalue { i32, [3 x i32] } %v48, 0
  %v50 = extractvalue { i32, [3 x i32] } %v48, 1, 0
  %v51 = extractvalue { i32, [3 x i32] } %v48, 1, 1
  %v52 = extractvalue { i32, [3 x i32] } %v48, 1, 2
  br label %bb6
bb5:
  %v53 = insertvalue { i32, [3 x i32] } undef, i32 0, 0
  %v54 = extractvalue { i32, [3 x i32] } %v53, 0
  %v55 = extractvalue { i32, [3 x i32] } %v53, 1, 0
  %v56 = extractvalue { i32, [3 x i32] } %v53, 1, 1
  %v57 = extractvalue { i32, [3 x i32] } %v53, 1, 2
  br label %bb6
bb6:
  %v58 = phi i32 [ %v49, %bb4 ], [ %v54, %bb5 ]
  %v59 = phi i32 [ %v50, %bb4 ], [ %v55, %bb5 ]
  %v60 = phi i32 [ %v51, %bb4 ], [ %v56, %bb5 ]
  %v61 = phi i32 [ %v52, %bb4 ], [ %v57, %bb5 ]
  %v62 = insertvalue { i32, [3 x i32] } undef, i32 %v58, 0
  %v63 = insertvalue { i32, [3 x i32] } %v62, i32 %v59, 1, 0
  %v64 = insertvalue { i32, [3 x i32] } %v63, i32 %v60, 1, 1
  %v65 = insertvalue { i32, [3 x i32] } %v64, i32 %v61, 1, 2
  %v66 = extractvalue { i32, [3 x i32] } %v65, 0
  %v67 = zext i32 %v66 to i64
  %v68 = icmp eq i64 %v67, 0
  br i1 %v68, label %bb9, label %bb7
bb7:
  %v69 = icmp eq i64 %v67, 1
  br i1 %v69, label %bb10, label %bb8
bb8:
  unreachable
bb9:
  br label %bb11
bb10:
  %v70 = extractvalue { i32, [3 x i32] } %v65, 1
  store [3 x i32] %v70, ptr %v28, align 4
  %v71 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 0
  %v72 = load i32, ptr %v71, align 4
  %v73 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 1
  %v74 = load i32, ptr %v73, align 4
  %v75 = getelementptr inbounds [3 x i32], ptr %v28, i32 0, i64 2
  %v76 = load i32, ptr %v75, align 4
  br label %bb11
bb11:
  %v77 = phi i32 [ %v125, %bb9 ], [ %v72, %bb10 ]
  %v78 = phi i32 [ %v126, %bb9 ], [ %v74, %bb10 ]
  %v79 = phi i32 [ %v127, %bb9 ], [ %v76, %bb10 ]
  %v80 = mul i32 %v77, %v78
  %v81 = mul i32 %v80, %v79
  %v82 = mul i32 %v125, %v126
  %v83 = mul i32 %v82, %v127
  %v84 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #0
  br label %bb32
bb12:
  %v85 = phi i32 [ %v110, %bb21 ], [ %v137, %bb34 ]
  %v86 = icmp ult i32 %v85, %v81
  %v87 = xor i1 %v86, 1
  br i1 %v87, label %bb22, label %bb13
bb13:
  %v88 = icmp eq i32 %v77, 0
  %v89 = xor i1 %v88, 1
  br i1 %v89, label %bb14, label %bb38
bb14:
  %v90 = urem i32 %v85, %v77
  %v91 = icmp eq i32 %v77, 0
  %v92 = xor i1 %v91, 1
  br i1 %v92, label %bb15, label %bb39
bb15:
  %v93 = udiv i32 %v85, %v77
  %v94 = icmp eq i32 %v78, 0
  %v95 = xor i1 %v94, 1
  br i1 %v95, label %bb16, label %bb40
bb16:
  %v96 = urem i32 %v93, %v78
  %v97 = mul i32 %v77, %v78
  %v98 = icmp eq i32 %v97, 0
  %v99 = xor i1 %v98, 1
  br i1 %v99, label %bb17, label %bb41
bb17:
  %v100 = udiv i32 %v85, %v97
  %v101 = insertvalue { i32, i32, i32 } undef, i32 %v90, 0
  %v102 = insertvalue { i32, i32, i32 } %v101, i32 %v96, 1
  %v103 = insertvalue { i32, i32, i32 } %v102, i32 %v100, 2
  %v104 = insertvalue { { i32, i32, i32 } } undef, { i32, i32, i32 } %v103, 0
  %v105 = extractvalue { { i32, i32, i32 } } %v104, 0
  %v106 = extractvalue { i32, i32, i32 } %v105, 0
  %v107 = extractvalue { i32, i32, i32 } %v105, 1
  %v108 = extractvalue { i32, i32, i32 } %v105, 2
  call void @_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_(ptr %v29, i32 %v106, i32 %v107, i32 %v108) #0
  br label %bb18
bb18:
  %v110 = add i32 %v85, %v83
  %v111 = icmp ult i32 %v110, %v81
  %v112 = xor i1 %v111, 1
  br i1 %v112, label %bb20, label %bb19
bb19:
  call void @llvm.nvvm.barrier.cta.sync.aligned.all(i32 0) #0
  br label %bb21
bb20:
  br label %bb21
bb21:
  br label %bb12
bb22:
  ret void
bb23:
  %v114 = call i32 @llvm.nvvm.read.ptx.sreg.tid.y() #0
  br label %bb24
bb24:
  %v115 = call i32 @llvm.nvvm.read.ptx.sreg.tid.z() #0
  br label %bb25
bb25:
  %v116 = insertvalue { i32, i32, i32 } undef, i32 %v30, 0
  %v117 = insertvalue { i32, i32, i32 } %v116, i32 %v114, 1
  %v118 = insertvalue { i32, i32, i32 } %v117, i32 %v115, 2
  store { i32, i32, i32 } %v118, ptr %v25, align 4
  %v119 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #0
  br label %bb26
bb26:
  %v120 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #0
  br label %bb27
bb27:
  %v121 = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #0
  br label %bb28
bb28:
  %v122 = insertvalue { i32, i32, i32 } undef, i32 %v119, 0
  %v123 = insertvalue { i32, i32, i32 } %v122, i32 %v120, 1
  %v124 = insertvalue { i32, i32, i32 } %v123, i32 %v121, 2
  store { i32, i32, i32 } %v124, ptr %v26, align 4
  %v125 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #0
  br label %bb29
bb29:
  %v126 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #0
  br label %bb30
bb30:
  %v127 = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #0
  br label %bb31
bb31:
  %v128 = extractvalue { ptr, i64 } %v24, 1
  %v129 = icmp uge i64 %v128, 3
  %v130 = xor i1 %v129, 1
  br i1 %v130, label %bb5, label %bb1
bb32:
  %v131 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #0
  br label %bb33
bb33:
  %v132 = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #0
  br label %bb34
bb34:
  %v133 = mul i32 %v131, %v125
  %v134 = add i32 %v84, %v133
  %v135 = mul i32 %v132, %v125
  %v136 = mul i32 %v135, %v126
  %v137 = add i32 %v134, %v136
  %v138 = bitcast ptr %v26 to ptr
  %v139 = bitcast ptr %v25 to ptr
  %v140 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } undef, ptr %v138, 0
  %v141 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v140, ptr %v139, 1
  %v142 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v141, { ptr, i64 } %v20, 2
  %v143 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v142, { ptr, i64 } %v23, 3
  %v144 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v143, { ptr, i64 } %v21, 4
  %v145 = insertvalue { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v144, { ptr, i64 } %v22, 5
  store { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } } %v145, ptr %v29, align 8
  br label %bb12
bb35:
  call void @llvm.trap() #0
  unreachable
bb36:
  call void @llvm.trap() #0
  unreachable
bb37:
  call void @llvm.trap() #0
  unreachable
bb38:
  call void @llvm.trap() #0
  unreachable
bb39:
  call void @llvm.trap() #0
  unreachable
bb40:
  call void @llvm.trap() #0
  unreachable
bb41:
  call void @llvm.trap() #0
  unreachable
}

declare { i32, i1 } @llvm.umul.with.overflow.i32(i32, i32)
declare { i32, i1 } @llvm.uadd.with.overflow.i32(i32, i32)
declare float @__nv_expf(float)

define void @_RNCNvNtCsJdVIZEJVCW_20nexus_aero_shaders3d7kernels91cuda_oxide_codegen_v1_cuda_oxide_kernel_246e25db_gpu_aero_probe_cuda_entry_8023f443f9ff91d40B5_(ptr %v0, i32 %v1, i32 %v2, i32 %v3) #0 {
entry:
  %v4 = insertvalue { i32, i32, i32 } undef, i32 %v1, 0
  %v5 = insertvalue { i32, i32, i32 } %v4, i32 %v2, 1
  %v6 = insertvalue { i32, i32, i32 } %v5, i32 %v3, 2
  br label %bb0
bb0:
  %v7 = phi ptr [ %v0, %entry ]
  %v8 = phi { i32, i32, i32 } [ %v6, %entry ]
  %v9 = alloca { i32, i32, i32 }, align 4
  %v10 = alloca { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, align 4
  %v11 = alloca { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, align 4
  %v12 = alloca { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, align 4
  store { i32, i32, i32 } %v8, ptr %v9, align 4
  %v13 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 0
  %v14 = load i32, ptr %v13, align 4
  %v15 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 1
  %v16 = load i32, ptr %v15, align 4
  %v17 = getelementptr inbounds { i32, i32, i32 }, ptr %v9, i32 0, i32 2
  %v18 = load i32, ptr %v17, align 4
  %v19 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 0
  %v20 = load ptr, ptr %v19, align 8
  %v21 = getelementptr inbounds { i32, i32, i32 }, ptr %v20, i32 0, i32 0
  %v22 = load i32, ptr %v21, align 4
  %v23 = getelementptr inbounds { i32, i32, i32 }, ptr %v20, i32 0, i32 1
  %v24 = load i32, ptr %v23, align 4
  %v25 = getelementptr inbounds { i32, i32, i32 }, ptr %v20, i32 0, i32 2
  %v26 = load i32, ptr %v25, align 4
  %v27 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v14, i32 %v22) #0
  %v28 = extractvalue { i32, i1 } %v27, 1
  %v29 = xor i1 %v28, 1
  br i1 %v29, label %bb15, label %bb29
bb1:
  br label %bb8
bb2:
  %v30 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v31 = load { ptr, i64 }, ptr %v30, align 8
  %v32 = extractvalue { ptr, i64 } %v31, 1
  %v33 = icmp uge i64 %v112, %v32
  %v34 = xor i1 %v33, 1
  br i1 %v34, label %bb4, label %bb3
bb3:
  br label %bb8
bb4:
  %v35 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v36 = load { ptr, i64 }, ptr %v35, align 8
  %v37 = extractvalue { ptr, i64 } %v36, 1
  %v38 = icmp eq i64 %v37, 0
  br i1 %v38, label %bb5, label %bb6
bb5:
  br label %bb8
bb6:
  %v39 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v40 = load { ptr, i64 }, ptr %v39, align 8
  %v41 = extractvalue { ptr, i64 } %v40, 1
  %v42 = icmp eq i64 %v41, 0
  br i1 %v42, label %bb7, label %bb9
bb7:
  br label %bb8
bb8:
  br label %bb14
bb9:
  %v43 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v44 = load { ptr, i64 }, ptr %v43, align 8
  %v45 = extractvalue { ptr, i64 } %v44, 1
  %v46 = icmp ult i64 %v112, %v45
  br i1 %v46, label %bb21, label %bb30
bb10:
  %v47 = urem i64 %v112, %v146
  %v48 = extractvalue { ptr, i64 } %v143, 1
  %v49 = icmp ult i64 %v47, %v48
  br i1 %v49, label %bb22, label %bb31
bb11:
  %v50 = urem i64 %v112, %v156
  %v51 = extractvalue { ptr, i64 } %v153, 1
  %v52 = icmp ult i64 %v50, %v51
  br i1 %v52, label %bb23, label %bb32
bb12:
  %v53 = bitcast ptr %v11 to ptr
  %v54 = extractvalue { float, float, float, float } %v121, 0
  %v55 = extractvalue { float, float, float, float } %v121, 1
  %v56 = extractvalue { float, float, float, float } %v121, 2
  %v57 = extractvalue { float, float, float, float } %v121, 3
  %v58 = extractvalue { float, float, float } %v123, 0
  %v59 = extractvalue { float, float, float } %v123, 1
  %v60 = extractvalue { float, float, float } %v123, 2
  %v61 = extractvalue { float, float, float } %v127, 0
  %v62 = extractvalue { float, float, float } %v127, 1
  %v63 = extractvalue { float, float, float } %v127, 2
  %v64 = call { { float, float, float }, { float, float, float } } @nexus_aero_model3d__thruster_wrench(float %v54, float %v55, float %v56, float %v57, float %v58, float %v59, float %v60, float %v61, float %v62, float %v63, float %v133, ptr %v53) #0
  br label %bb13
bb13:
  %v65 = extractvalue { { float, float, float }, { float, float, float } } %v64, 0
  %v66 = extractvalue { { float, float, float }, { float, float, float } } %v64, 1
  %v67 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 3
  %v68 = load { ptr, i64 }, ptr %v67, align 8
  %v69 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 0
  %v70 = load { float, float, float }, ptr %v69, align 4
  %v71 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 4
  %v72 = load float, ptr %v71, align 4
  %v73 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 1
  %v74 = load { float, float, float }, ptr %v73, align 4
  %v75 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 5
  %v76 = load float, ptr %v75, align 4
  %v77 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 2
  %v78 = load { float, float, float }, ptr %v77, align 4
  %v79 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v11, i32 0, i32 5
  %v80 = load float, ptr %v79, align 4
  %v81 = fcmp ole float %v80, 0.0
  %v82 = xor i1 %v81, 1
  br i1 %v82, label %bb25, label %bb24
bb14:
  ret void
bb15:
  %v83 = extractvalue { i32, i1 } %v27, 0
  %v84 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v16, i32 %v24) #0
  %v85 = extractvalue { i32, i1 } %v84, 1
  %v86 = xor i1 %v85, 1
  br i1 %v86, label %bb16, label %bb33
bb16:
  %v87 = extractvalue { i32, i1 } %v84, 0
  %v88 = call { i32, i1 } @llvm.umul.with.overflow.i32(i32 %v18, i32 %v26) #0
  %v89 = extractvalue { i32, i1 } %v88, 1
  %v90 = xor i1 %v89, 1
  br i1 %v90, label %bb17, label %bb34
bb17:
  %v91 = extractvalue { i32, i1 } %v88, 0
  %v92 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 1
  %v93 = load ptr, ptr %v92, align 8
  %v94 = getelementptr inbounds { i32, i32, i32 }, ptr %v93, i32 0, i32 0
  %v95 = load i32, ptr %v94, align 4
  %v96 = getelementptr inbounds { i32, i32, i32 }, ptr %v93, i32 0, i32 1
  %v97 = load i32, ptr %v96, align 4
  %v98 = getelementptr inbounds { i32, i32, i32 }, ptr %v93, i32 0, i32 2
  %v99 = load i32, ptr %v98, align 4
  %v100 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v83, i32 %v95) #0
  %v101 = extractvalue { i32, i1 } %v100, 1
  %v102 = xor i1 %v101, 1
  br i1 %v102, label %bb18, label %bb35
bb18:
  %v103 = extractvalue { i32, i1 } %v100, 0
  %v104 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v87, i32 %v97) #0
  %v105 = extractvalue { i32, i1 } %v104, 1
  %v106 = xor i1 %v105, 1
  br i1 %v106, label %bb19, label %bb36
bb19:
  %v107 = extractvalue { i32, i1 } %v104, 0
  %v108 = call { i32, i1 } @llvm.uadd.with.overflow.i32(i32 %v91, i32 %v99) #0
  %v109 = extractvalue { i32, i1 } %v108, 1
  %v110 = xor i1 %v109, 1
  br i1 %v110, label %bb20, label %bb37
bb20:
  %v111 = extractvalue { i32, i1 } %v108, 0
  %v112 = zext i32 %v103 to i64
  %v113 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 2
  %v114 = load { ptr, i64 }, ptr %v113, align 8
  %v115 = extractvalue { ptr, i64 } %v114, 1
  %v116 = icmp uge i64 %v112, %v115
  %v117 = xor i1 %v116, 1
  br i1 %v117, label %bb2, label %bb1
bb21:
  %v118 = extractvalue { ptr, i64 } %v44, 0
  %v119 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v118, i64 %v112
  %v120 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 0
  %v121 = load { float, float, float, float }, ptr %v120, align 4
  %v122 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 1
  %v123 = load { float, float, float }, ptr %v122, align 4
  %v124 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 2
  %v125 = load float, ptr %v124, align 4
  %v126 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 3
  %v127 = load { float, float, float }, ptr %v126, align 4
  %v128 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 4
  %v129 = load float, ptr %v128, align 4
  %v130 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 5
  %v131 = load { float, float, float }, ptr %v130, align 4
  %v132 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 6
  %v133 = load float, ptr %v132, align 4
  %v134 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 7
  %v135 = load { float, float, float }, ptr %v134, align 4
  %v136 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 8
  %v137 = load float, ptr %v136, align 4
  %v138 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 9
  %v139 = load { float, float, float }, ptr %v138, align 4
  %v140 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v119, i32 0, i32 10
  %v141 = load float, ptr %v140, align 4
  %v142 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v143 = load { ptr, i64 }, ptr %v142, align 8
  %v144 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 4
  %v145 = load { ptr, i64 }, ptr %v144, align 8
  %v146 = extractvalue { ptr, i64 } %v145, 1
  %v147 = icmp eq i64 %v146, 0
  %v148 = xor i1 %v147, 1
  br i1 %v148, label %bb10, label %bb38
bb22:
  %v149 = extractvalue { ptr, i64 } %v143, 0
  %v150 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v149, i64 %v47
  %v151 = load { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v150, align 4
  store { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] } %v151, ptr %v10, align 4
  %v152 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v153 = load { ptr, i64 }, ptr %v152, align 8
  %v154 = getelementptr inbounds { ptr, ptr, { ptr, i64 }, { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }, ptr %v7, i32 0, i32 5
  %v155 = load { ptr, i64 }, ptr %v154, align 8
  %v156 = extractvalue { ptr, i64 } %v155, 1
  %v157 = icmp eq i64 %v156, 0
  %v158 = xor i1 %v157, 1
  br i1 %v158, label %bb11, label %bb39
bb23:
  %v159 = extractvalue { ptr, i64 } %v153, 0
  %v160 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v159, i64 %v50
  %v161 = load { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v160, align 4
  store { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 } %v161, ptr %v11, align 4
  %v162 = bitcast ptr %v10 to ptr
  %v163 = extractvalue { float, float, float, float } %v121, 0
  %v164 = extractvalue { float, float, float, float } %v121, 1
  %v165 = extractvalue { float, float, float, float } %v121, 2
  %v166 = extractvalue { float, float, float, float } %v121, 3
  %v167 = extractvalue { float, float, float } %v123, 0
  %v168 = extractvalue { float, float, float } %v123, 1
  %v169 = extractvalue { float, float, float } %v123, 2
  %v170 = extractvalue { float, float, float } %v127, 0
  %v171 = extractvalue { float, float, float } %v127, 1
  %v172 = extractvalue { float, float, float } %v127, 2
  %v173 = extractvalue { float, float, float } %v131, 0
  %v174 = extractvalue { float, float, float } %v131, 1
  %v175 = extractvalue { float, float, float } %v131, 2
  %v176 = extractvalue { float, float, float } %v135, 0
  %v177 = extractvalue { float, float, float } %v135, 1
  %v178 = extractvalue { float, float, float } %v135, 2
  %v179 = extractvalue { float, float, float } %v139, 0
  %v180 = extractvalue { float, float, float } %v139, 1
  %v181 = extractvalue { float, float, float } %v139, 2
  %v182 = call { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } @nexus_aero_model3d__surface_forces(float %v163, float %v164, float %v165, float %v166, float %v167, float %v168, float %v169, float %v170, float %v171, float %v172, float %v173, float %v174, float %v175, float %v176, float %v177, float %v178, float %v179, float %v180, float %v181, float %v125, float %v129, ptr %v162) #0
  store { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v182, ptr %v12, align 4
  br label %bb12
bb24:
  br label %bb26
bb25:
  %v183 = fsub contract float %v129, %v137
  %v184 = fneg float %v141
  %v185 = fdiv contract float %v184, %v80
  %v186 = call float @__nv_expf(float %v185) #0
  br label %bb27
bb26:
  %v187 = phi float [ %v129, %bb24 ], [ %v206, %bb27 ]
  %v188 = getelementptr inbounds { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float }, ptr %v12, i32 0, i32 3
  %v189 = load { float, float, float }, ptr %v188, align 4
  %v190 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } undef, { float, float, float } %v70, 0
  %v191 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v190, float %v72, 1
  %v192 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v191, { float, float, float } %v74, 2
  %v193 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v192, float %v76, 3
  %v194 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v193, { float, float, float } %v78, 4
  %v195 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v194, float %v187, 5
  %v196 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v195, { float, float, float } %v189, 6
  %v197 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v196, float 0.0, 7
  %v198 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v197, { float, float, float } %v65, 8
  %v199 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v198, float 0.0, 9
  %v200 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v199, { float, float, float } %v66, 10
  %v201 = insertvalue { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v200, float 0.0, 11
  %v202 = extractvalue { ptr, i64 } %v68, 1
  %v203 = icmp ult i64 %v112, %v202
  br i1 %v203, label %bb28, label %bb40
bb27:
  %v204 = fsub contract float 1.0, %v186
  %v205 = fmul contract float %v183, %v204
  %v206 = fadd contract float %v137, %v205
  br label %bb26
bb28:
  %v207 = extractvalue { ptr, i64 } %v68, 0
  %v208 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float }, ptr %v207, i64 %v112
  store { { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float, { float, float, float }, float } %v201, ptr %v208, align 4
  br label %bb14
bb29:
  call void @llvm.trap() #0
  unreachable
bb30:
  call void @llvm.trap() #0
  unreachable
bb31:
  call void @llvm.trap() #0
  unreachable
bb32:
  call void @llvm.trap() #0
  unreachable
bb33:
  call void @llvm.trap() #0
  unreachable
bb34:
  call void @llvm.trap() #0
  unreachable
bb35:
  call void @llvm.trap() #0
  unreachable
bb36:
  call void @llvm.trap() #0
  unreachable
bb37:
  call void @llvm.trap() #0
  unreachable
bb38:
  call void @llvm.trap() #0
  unreachable
bb39:
  call void @llvm.trap() #0
  unreachable
bb40:
  call void @llvm.trap() #0
  unreachable
}

define { { float, float, float }, { float, float, float } } @nexus_aero_model3d__thruster_wrench(float %v0, float %v1, float %v2, float %v3, float %v4, float %v5, float %v6, float %v7, float %v8, float %v9, float %v10, ptr %v11) #0 {
entry:
  %v12 = insertvalue { float, float, float, float } undef, float %v0, 0
  %v13 = insertvalue { float, float, float, float } %v12, float %v1, 1
  %v14 = insertvalue { float, float, float, float } %v13, float %v2, 2
  %v15 = insertvalue { float, float, float, float } %v14, float %v3, 3
  %v16 = insertvalue { float, float, float } undef, float %v4, 0
  %v17 = insertvalue { float, float, float } %v16, float %v5, 1
  %v18 = insertvalue { float, float, float } %v17, float %v6, 2
  %v19 = insertvalue { float, float, float } undef, float %v7, 0
  %v20 = insertvalue { float, float, float } %v19, float %v8, 1
  %v21 = insertvalue { float, float, float } %v20, float %v9, 2
  br label %bb0
bb0:
  %v22 = phi { float, float, float, float } [ %v15, %entry ]
  %v23 = phi { float, float, float } [ %v18, %entry ]
  %v24 = phi { float, float, float } [ %v21, %entry ]
  %v25 = phi float [ %v10, %entry ]
  %v26 = phi ptr [ %v11, %entry ]
  %v27 = alloca { float, float, float }, align 4
  %v28 = alloca { float, float, float }, align 4
  %v29 = alloca { float, float, float }, align 4
  %v30 = alloca { float, float, float }, align 4
  store { float, float, float } %v23, ptr %v27, align 4
  store { float, float, float } %v24, ptr %v28, align 4
  %v31 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v26, i32 0, i32 2
  %v32 = load { float, float, float }, ptr %v31, align 4
  %v33 = extractvalue { float, float, float, float } %v22, 0
  %v34 = extractvalue { float, float, float, float } %v22, 1
  %v35 = extractvalue { float, float, float, float } %v22, 2
  %v36 = extractvalue { float, float, float, float } %v22, 3
  %v37 = extractvalue { float, float, float } %v32, 0
  %v38 = extractvalue { float, float, float } %v32, 1
  %v39 = extractvalue { float, float, float } %v32, 2
  %v40 = call { float, float, float } @glamx__Quat__mul_vec3(float %v33, float %v34, float %v35, float %v36, float %v37, float %v38, float %v39) #0
  store { float, float, float } %v40, ptr %v29, align 4
  br label %bb1
bb1:
  %v41 = getelementptr inbounds { float, float, float }, ptr %v27, i32 0, i32 0
  %v42 = load float, ptr %v41, align 4
  %v43 = getelementptr inbounds { float, float, float }, ptr %v27, i32 0, i32 1
  %v44 = load float, ptr %v43, align 4
  %v45 = getelementptr inbounds { float, float, float }, ptr %v27, i32 0, i32 2
  %v46 = load float, ptr %v45, align 4
  %v47 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v26, i32 0, i32 0
  %v48 = load { float, float, float }, ptr %v47, align 4
  %v49 = extractvalue { float, float, float, float } %v22, 0
  %v50 = extractvalue { float, float, float, float } %v22, 1
  %v51 = extractvalue { float, float, float, float } %v22, 2
  %v52 = extractvalue { float, float, float, float } %v22, 3
  %v53 = extractvalue { float, float, float } %v48, 0
  %v54 = extractvalue { float, float, float } %v48, 1
  %v55 = extractvalue { float, float, float } %v48, 2
  %v56 = call { float, float, float } @glamx__Quat__mul_vec3(float %v49, float %v50, float %v51, float %v52, float %v53, float %v54, float %v55) #0
  store { float, float, float } %v56, ptr %v30, align 4
  br label %bb2
bb2:
  %v57 = getelementptr inbounds { float, float, float }, ptr %v30, i32 0, i32 0
  %v58 = load float, ptr %v57, align 4
  %v59 = fadd contract float %v42, %v58
  %v60 = getelementptr inbounds { float, float, float }, ptr %v30, i32 0, i32 1
  %v61 = load float, ptr %v60, align 4
  %v62 = fadd contract float %v44, %v61
  %v63 = getelementptr inbounds { float, float, float }, ptr %v30, i32 0, i32 2
  %v64 = load float, ptr %v63, align 4
  %v65 = fadd contract float %v46, %v64
  %v66 = getelementptr inbounds { float, float, float }, ptr %v29, i32 0, i32 0
  %v67 = load float, ptr %v66, align 4
  %v68 = getelementptr inbounds { float, float, float }, ptr %v29, i32 0, i32 1
  %v69 = load float, ptr %v68, align 4
  %v70 = getelementptr inbounds { float, float, float }, ptr %v29, i32 0, i32 2
  %v71 = load float, ptr %v70, align 4
  %v72 = fmul contract float %v67, %v25
  %v73 = fmul contract float %v69, %v25
  %v74 = fmul contract float %v71, %v25
  %v75 = insertvalue { float, float, float } undef, float %v72, 0
  %v76 = insertvalue { float, float, float } %v75, float %v73, 1
  %v77 = insertvalue { float, float, float } %v76, float %v74, 2
  %v78 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v26, i32 0, i32 4
  %v79 = load float, ptr %v78, align 4
  %v80 = fneg float %v79
  %v81 = getelementptr inbounds { { float, float, float }, float, { float, float, float }, float, float, float, i32, i32 }, ptr %v26, i32 0, i32 3
  %v82 = load float, ptr %v81, align 4
  %v83 = fmul contract float %v80, %v82
  %v84 = fmul contract float %v83, %v25
  %v85 = fmul contract float %v67, %v84
  %v86 = fmul contract float %v69, %v84
  %v87 = fmul contract float %v71, %v84
  %v88 = getelementptr inbounds { float, float, float }, ptr %v28, i32 0, i32 0
  %v89 = load float, ptr %v88, align 4
  %v90 = getelementptr inbounds { float, float, float }, ptr %v28, i32 0, i32 1
  %v91 = load float, ptr %v90, align 4
  %v92 = getelementptr inbounds { float, float, float }, ptr %v28, i32 0, i32 2
  %v93 = load float, ptr %v92, align 4
  %v94 = fsub contract float %v59, %v89
  %v95 = fsub contract float %v62, %v91
  %v96 = fsub contract float %v65, %v93
  %v97 = fmul contract float %v95, %v74
  %v98 = fmul contract float %v73, %v96
  %v99 = fsub contract float %v97, %v98
  %v100 = fmul contract float %v96, %v72
  %v101 = fmul contract float %v74, %v94
  %v102 = fsub contract float %v100, %v101
  %v103 = fmul contract float %v94, %v73
  %v104 = fmul contract float %v72, %v95
  %v105 = fsub contract float %v103, %v104
  %v106 = fadd contract float %v99, %v85
  %v107 = fadd contract float %v102, %v86
  %v108 = fadd contract float %v105, %v87
  %v109 = insertvalue { float, float, float } undef, float %v106, 0
  %v110 = insertvalue { float, float, float } %v109, float %v107, 1
  %v111 = insertvalue { float, float, float } %v110, float %v108, 2
  %v112 = insertvalue { { float, float, float }, { float, float, float } } undef, { float, float, float } %v77, 0
  %v113 = insertvalue { { float, float, float }, { float, float, float } } %v112, { float, float, float } %v111, 1
  ret { { float, float, float }, { float, float, float } } %v113
}

declare float @__nv_atan2f(float, float)
declare float @__nv_sqrtf(float)

define { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } @nexus_aero_model3d__surface_forces(float %v0, float %v1, float %v2, float %v3, float %v4, float %v5, float %v6, float %v7, float %v8, float %v9, float %v10, float %v11, float %v12, float %v13, float %v14, float %v15, float %v16, float %v17, float %v18, float %v19, float %v20, ptr %v21) #0 {
entry:
  %v22 = insertvalue { float, float, float, float } undef, float %v0, 0
  %v23 = insertvalue { float, float, float, float } %v22, float %v1, 1
  %v24 = insertvalue { float, float, float, float } %v23, float %v2, 2
  %v25 = insertvalue { float, float, float, float } %v24, float %v3, 3
  %v26 = insertvalue { float, float, float } undef, float %v4, 0
  %v27 = insertvalue { float, float, float } %v26, float %v5, 1
  %v28 = insertvalue { float, float, float } %v27, float %v6, 2
  %v29 = insertvalue { float, float, float } undef, float %v7, 0
  %v30 = insertvalue { float, float, float } %v29, float %v8, 1
  %v31 = insertvalue { float, float, float } %v30, float %v9, 2
  %v32 = insertvalue { float, float, float } undef, float %v10, 0
  %v33 = insertvalue { float, float, float } %v32, float %v11, 1
  %v34 = insertvalue { float, float, float } %v33, float %v12, 2
  %v35 = insertvalue { float, float, float } undef, float %v13, 0
  %v36 = insertvalue { float, float, float } %v35, float %v14, 1
  %v37 = insertvalue { float, float, float } %v36, float %v15, 2
  %v38 = insertvalue { float, float, float } undef, float %v16, 0
  %v39 = insertvalue { float, float, float } %v38, float %v17, 1
  %v40 = insertvalue { float, float, float } %v39, float %v18, 2
  br label %bb0
bb0:
  %v41 = phi { float, float, float, float } [ %v25, %entry ]
  %v42 = phi { float, float, float } [ %v28, %entry ]
  %v43 = phi { float, float, float } [ %v31, %entry ]
  %v44 = phi { float, float, float } [ %v34, %entry ]
  %v45 = phi { float, float, float } [ %v37, %entry ]
  %v46 = phi { float, float, float } [ %v40, %entry ]
  %v47 = phi float [ %v19, %entry ]
  %v48 = phi float [ %v20, %entry ]
  %v49 = phi ptr [ %v21, %entry ]
  %v50 = alloca { float, float, float }, align 4
  %v51 = alloca { float, float, float }, align 4
  %v52 = alloca { float, float, float }, align 4
  %v53 = alloca { float, float, float }, align 4
  %v54 = alloca { float, float, float }, align 4
  %v55 = alloca { float, float, float }, align 4
  %v56 = alloca { float, float, float }, align 4
  %v57 = alloca { float, float, float }, align 4
  %v58 = alloca { float, float, float }, align 4
  store { float, float, float } %v42, ptr %v50, align 4
  store { float, float, float } %v43, ptr %v51, align 4
  store { float, float, float } %v44, ptr %v52, align 4
  store { float, float, float } %v45, ptr %v53, align 4
  store { float, float, float } %v46, ptr %v54, align 4
  %v59 = getelementptr inbounds { float, float, float }, ptr %v50, i32 0, i32 0
  %v60 = load float, ptr %v59, align 4
  %v61 = getelementptr inbounds { float, float, float }, ptr %v50, i32 0, i32 1
  %v62 = load float, ptr %v61, align 4
  %v63 = getelementptr inbounds { float, float, float }, ptr %v50, i32 0, i32 2
  %v64 = load float, ptr %v63, align 4
  %v65 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v49, i32 0, i32 1
  %v66 = load { float, float, float }, ptr %v65, align 4
  %v67 = extractvalue { float, float, float, float } %v41, 0
  %v68 = extractvalue { float, float, float, float } %v41, 1
  %v69 = extractvalue { float, float, float, float } %v41, 2
  %v70 = extractvalue { float, float, float, float } %v41, 3
  %v71 = extractvalue { float, float, float } %v66, 0
  %v72 = extractvalue { float, float, float } %v66, 1
  %v73 = extractvalue { float, float, float } %v66, 2
  %v74 = call { float, float, float } @glamx__Quat__mul_vec3(float %v67, float %v68, float %v69, float %v70, float %v71, float %v72, float %v73) #0
  store { float, float, float } %v74, ptr %v55, align 4
  br label %bb5
bb1:
  %v75 = insertvalue { float, float, float } undef, float 0.0, 0
  %v76 = insertvalue { float, float, float } %v75, float 0.0, 1
  %v77 = insertvalue { float, float, float } %v76, float 0.0, 2
  %v78 = insertvalue { float, float, float } undef, float 0.0, 0
  %v79 = insertvalue { float, float, float } %v78, float 0.0, 1
  %v80 = insertvalue { float, float, float } %v79, float 0.0, 2
  %v81 = insertvalue { float, float, float } undef, float 0.0, 0
  %v82 = insertvalue { float, float, float } %v81, float 0.0, 1
  %v83 = insertvalue { float, float, float } %v82, float 0.0, 2
  %v84 = insertvalue { float, float, float } undef, float 0.0, 0
  %v85 = insertvalue { float, float, float } %v84, float 0.0, 1
  %v86 = insertvalue { float, float, float } %v85, float 0.0, 2
  %v87 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } undef, { float, float, float } %v77, 0
  %v88 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v87, { float, float, float } %v80, 1
  %v89 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v88, { float, float, float } %v83, 2
  %v90 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v89, { float, float, float } %v86, 3
  %v91 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v90, float 0.0, 4
  %v92 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v91, float 0.0, 5
  %v93 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 0, 0
  %v94 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 0, 1
  %v95 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 0, 2
  %v96 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 1, 0
  %v97 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 1, 1
  %v98 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 1, 2
  %v99 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 2, 0
  %v100 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 2, 1
  %v101 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 2, 2
  %v102 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 3, 0
  %v103 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 3, 1
  %v104 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 3, 2
  %v105 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 4
  %v106 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v92, 5
  br label %bb4
bb2:
  %v107 = fneg float %v266
  %v108 = call float @__nv_atan2f(float %v107, float %v255) #0
  br label %bb10
bb3:
  %v109 = extractvalue { float, float, float } %v278, 0
  %v110 = extractvalue { float, float, float } %v278, 1
  %v111 = extractvalue { float, float, float } %v278, 2
  %v112 = fmul contract float %v246, %v255
  %v113 = fmul contract float %v248, %v255
  %v114 = fmul contract float %v250, %v255
  %v115 = fmul contract float %v257, %v266
  %v116 = fmul contract float %v259, %v266
  %v117 = fmul contract float %v261, %v266
  %v118 = fadd contract float %v112, %v115
  %v119 = fadd contract float %v113, %v116
  %v120 = fadd contract float %v114, %v117
  %v121 = call float @__nv_sqrtf(float %v269) #0
  br label %bb11
bb4:
  %v122 = phi float [ %v93, %bb1 ], [ %v350, %bb11 ]
  %v123 = phi float [ %v94, %bb1 ], [ %v351, %bb11 ]
  %v124 = phi float [ %v95, %bb1 ], [ %v352, %bb11 ]
  %v125 = phi float [ %v96, %bb1 ], [ %v353, %bb11 ]
  %v126 = phi float [ %v97, %bb1 ], [ %v354, %bb11 ]
  %v127 = phi float [ %v98, %bb1 ], [ %v355, %bb11 ]
  %v128 = phi float [ %v99, %bb1 ], [ %v356, %bb11 ]
  %v129 = phi float [ %v100, %bb1 ], [ %v357, %bb11 ]
  %v130 = phi float [ %v101, %bb1 ], [ %v358, %bb11 ]
  %v131 = phi float [ %v102, %bb1 ], [ %v359, %bb11 ]
  %v132 = phi float [ %v103, %bb1 ], [ %v360, %bb11 ]
  %v133 = phi float [ %v104, %bb1 ], [ %v361, %bb11 ]
  %v134 = phi float [ %v105, %bb1 ], [ %v362, %bb11 ]
  %v135 = phi float [ %v106, %bb1 ], [ %v363, %bb11 ]
  %v136 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } undef, float %v122, 0, 0
  %v137 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v136, float %v123, 0, 1
  %v138 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v137, float %v124, 0, 2
  %v139 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v138, float %v125, 1, 0
  %v140 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v139, float %v126, 1, 1
  %v141 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v140, float %v127, 1, 2
  %v142 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v141, float %v128, 2, 0
  %v143 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v142, float %v129, 2, 1
  %v144 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v143, float %v130, 2, 2
  %v145 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v144, float %v131, 3, 0
  %v146 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v145, float %v132, 3, 1
  %v147 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v146, float %v133, 3, 2
  %v148 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v147, float %v134, 4
  %v149 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v148, float %v135, 5
  ret { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v149
bb5:
  %v150 = getelementptr inbounds { float, float, float }, ptr %v55, i32 0, i32 0
  %v151 = load float, ptr %v150, align 4
  %v152 = fadd contract float %v60, %v151
  %v153 = getelementptr inbounds { float, float, float }, ptr %v55, i32 0, i32 1
  %v154 = load float, ptr %v153, align 4
  %v155 = fadd contract float %v62, %v154
  %v156 = getelementptr inbounds { float, float, float }, ptr %v55, i32 0, i32 2
  %v157 = load float, ptr %v156, align 4
  %v158 = fadd contract float %v64, %v157
  %v159 = getelementptr inbounds { float, float, float }, ptr %v51, i32 0, i32 0
  %v160 = load float, ptr %v159, align 4
  %v161 = getelementptr inbounds { float, float, float }, ptr %v51, i32 0, i32 1
  %v162 = load float, ptr %v161, align 4
  %v163 = getelementptr inbounds { float, float, float }, ptr %v51, i32 0, i32 2
  %v164 = load float, ptr %v163, align 4
  %v165 = fsub contract float %v152, %v160
  %v166 = fsub contract float %v155, %v162
  %v167 = fsub contract float %v158, %v164
  %v168 = getelementptr inbounds { float, float, float }, ptr %v52, i32 0, i32 0
  %v169 = load float, ptr %v168, align 4
  %v170 = getelementptr inbounds { float, float, float }, ptr %v52, i32 0, i32 1
  %v171 = load float, ptr %v170, align 4
  %v172 = getelementptr inbounds { float, float, float }, ptr %v52, i32 0, i32 2
  %v173 = load float, ptr %v172, align 4
  %v174 = getelementptr inbounds { float, float, float }, ptr %v53, i32 0, i32 0
  %v175 = load float, ptr %v174, align 4
  %v176 = getelementptr inbounds { float, float, float }, ptr %v53, i32 0, i32 1
  %v177 = load float, ptr %v176, align 4
  %v178 = getelementptr inbounds { float, float, float }, ptr %v53, i32 0, i32 2
  %v179 = load float, ptr %v178, align 4
  %v180 = fmul contract float %v177, %v167
  %v181 = fmul contract float %v166, %v179
  %v182 = fsub contract float %v180, %v181
  %v183 = fmul contract float %v179, %v165
  %v184 = fmul contract float %v167, %v175
  %v185 = fsub contract float %v183, %v184
  %v186 = fmul contract float %v175, %v166
  %v187 = fmul contract float %v165, %v177
  %v188 = fsub contract float %v186, %v187
  %v189 = fadd contract float %v169, %v182
  %v190 = fadd contract float %v171, %v185
  %v191 = fadd contract float %v173, %v188
  %v192 = getelementptr inbounds { float, float, float }, ptr %v54, i32 0, i32 0
  %v193 = load float, ptr %v192, align 4
  %v194 = getelementptr inbounds { float, float, float }, ptr %v54, i32 0, i32 1
  %v195 = load float, ptr %v194, align 4
  %v196 = getelementptr inbounds { float, float, float }, ptr %v54, i32 0, i32 2
  %v197 = load float, ptr %v196, align 4
  %v198 = fsub contract float %v189, %v193
  %v199 = fsub contract float %v190, %v195
  %v200 = fsub contract float %v191, %v197
  %v201 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v49, i32 0, i32 0
  %v202 = load { float, float, float, float }, ptr %v201, align 4
  %v203 = extractvalue { float, float, float, float } %v41, 0
  %v204 = extractvalue { float, float, float, float } %v41, 1
  %v205 = extractvalue { float, float, float, float } %v41, 2
  %v206 = extractvalue { float, float, float, float } %v41, 3
  %v207 = extractvalue { float, float, float, float } %v202, 0
  %v208 = extractvalue { float, float, float, float } %v202, 1
  %v209 = extractvalue { float, float, float, float } %v202, 2
  %v210 = extractvalue { float, float, float, float } %v202, 3
  %v211 = call { float, float, float, float } @glamx__Quat__mul_quat(float %v203, float %v204, float %v205, float %v206, float %v207, float %v208, float %v209, float %v210) #0
  br label %bb6
bb6:
  %v212 = insertvalue { float, float, float } undef, float 1.0, 0
  %v213 = insertvalue { float, float, float } %v212, float 0.0, 1
  %v214 = insertvalue { float, float, float } %v213, float 0.0, 2
  %v215 = extractvalue { float, float, float, float } %v211, 0
  %v216 = extractvalue { float, float, float, float } %v211, 1
  %v217 = extractvalue { float, float, float, float } %v211, 2
  %v218 = extractvalue { float, float, float, float } %v211, 3
  %v219 = extractvalue { float, float, float } %v214, 0
  %v220 = extractvalue { float, float, float } %v214, 1
  %v221 = extractvalue { float, float, float } %v214, 2
  %v222 = call { float, float, float } @glamx__Quat__mul_vec3(float %v215, float %v216, float %v217, float %v218, float %v219, float %v220, float %v221) #0
  store { float, float, float } %v222, ptr %v56, align 4
  br label %bb7
bb7:
  %v223 = insertvalue { float, float, float } undef, float 0.0, 0
  %v224 = insertvalue { float, float, float } %v223, float 1.0, 1
  %v225 = insertvalue { float, float, float } %v224, float 0.0, 2
  %v226 = extractvalue { float, float, float, float } %v211, 0
  %v227 = extractvalue { float, float, float, float } %v211, 1
  %v228 = extractvalue { float, float, float, float } %v211, 2
  %v229 = extractvalue { float, float, float, float } %v211, 3
  %v230 = extractvalue { float, float, float } %v225, 0
  %v231 = extractvalue { float, float, float } %v225, 1
  %v232 = extractvalue { float, float, float } %v225, 2
  %v233 = call { float, float, float } @glamx__Quat__mul_vec3(float %v226, float %v227, float %v228, float %v229, float %v230, float %v231, float %v232) #0
  store { float, float, float } %v233, ptr %v57, align 4
  br label %bb8
bb8:
  %v234 = insertvalue { float, float, float } undef, float 0.0, 0
  %v235 = insertvalue { float, float, float } %v234, float 0.0, 1
  %v236 = insertvalue { float, float, float } %v235, float 1.0, 2
  %v237 = extractvalue { float, float, float, float } %v211, 0
  %v238 = extractvalue { float, float, float, float } %v211, 1
  %v239 = extractvalue { float, float, float, float } %v211, 2
  %v240 = extractvalue { float, float, float, float } %v211, 3
  %v241 = extractvalue { float, float, float } %v236, 0
  %v242 = extractvalue { float, float, float } %v236, 1
  %v243 = extractvalue { float, float, float } %v236, 2
  %v244 = call { float, float, float } @glamx__Quat__mul_vec3(float %v237, float %v238, float %v239, float %v240, float %v241, float %v242, float %v243) #0
  store { float, float, float } %v244, ptr %v58, align 4
  br label %bb9
bb9:
  %v245 = getelementptr inbounds { float, float, float }, ptr %v56, i32 0, i32 0
  %v246 = load float, ptr %v245, align 4
  %v247 = getelementptr inbounds { float, float, float }, ptr %v56, i32 0, i32 1
  %v248 = load float, ptr %v247, align 4
  %v249 = getelementptr inbounds { float, float, float }, ptr %v56, i32 0, i32 2
  %v250 = load float, ptr %v249, align 4
  %v251 = fmul contract float %v198, %v246
  %v252 = fmul contract float %v199, %v248
  %v253 = fadd contract float %v251, %v252
  %v254 = fmul contract float %v200, %v250
  %v255 = fadd contract float %v253, %v254
  %v256 = getelementptr inbounds { float, float, float }, ptr %v58, i32 0, i32 0
  %v257 = load float, ptr %v256, align 4
  %v258 = getelementptr inbounds { float, float, float }, ptr %v58, i32 0, i32 1
  %v259 = load float, ptr %v258, align 4
  %v260 = getelementptr inbounds { float, float, float }, ptr %v58, i32 0, i32 2
  %v261 = load float, ptr %v260, align 4
  %v262 = fmul contract float %v198, %v257
  %v263 = fmul contract float %v199, %v259
  %v264 = fadd contract float %v262, %v263
  %v265 = fmul contract float %v200, %v261
  %v266 = fadd contract float %v264, %v265
  %v267 = fmul contract float %v255, %v255
  %v268 = fmul contract float %v266, %v266
  %v269 = fadd contract float %v267, %v268
  %v270 = fcmp olt float %v269, 0.0000010000001111620804
  %v271 = xor i1 %v270, 1
  br i1 %v271, label %bb2, label %bb1
bb10:
  %v272 = fmul contract float 0.5, %v47
  %v273 = fmul contract float %v272, %v269
  %v274 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v49, i32 0, i32 12
  %v275 = load float, ptr %v274, align 4
  %v276 = fmul contract float %v275, %v48
  %v277 = fadd contract float %v108, %v276
  %v278 = call { float, float, float } @nexus_aero_model3d__coefficients(float %v277, ptr %v49) #0
  br label %bb3
bb11:
  %v279 = fdiv contract float 1.0, %v121
  %v280 = fmul contract float %v118, %v279
  %v281 = fmul contract float %v119, %v279
  %v282 = fmul contract float %v120, %v279
  %v283 = getelementptr inbounds { float, float, float }, ptr %v57, i32 0, i32 0
  %v284 = load float, ptr %v283, align 4
  %v285 = getelementptr inbounds { float, float, float }, ptr %v57, i32 0, i32 1
  %v286 = load float, ptr %v285, align 4
  %v287 = getelementptr inbounds { float, float, float }, ptr %v57, i32 0, i32 2
  %v288 = load float, ptr %v287, align 4
  %v289 = fmul contract float %v281, %v288
  %v290 = fmul contract float %v286, %v282
  %v291 = fsub contract float %v289, %v290
  %v292 = fmul contract float %v282, %v284
  %v293 = fmul contract float %v288, %v280
  %v294 = fsub contract float %v292, %v293
  %v295 = fmul contract float %v280, %v286
  %v296 = fmul contract float %v284, %v281
  %v297 = fsub contract float %v295, %v296
  %v298 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v49, i32 0, i32 2
  %v299 = load float, ptr %v298, align 4
  %v300 = fmul contract float %v273, %v299
  %v301 = fmul contract float %v300, %v109
  %v302 = fmul contract float %v291, %v301
  %v303 = fmul contract float %v294, %v301
  %v304 = fmul contract float %v297, %v301
  %v305 = insertvalue { float, float, float } undef, float %v302, 0
  %v306 = insertvalue { float, float, float } %v305, float %v303, 1
  %v307 = insertvalue { float, float, float } %v306, float %v304, 2
  %v308 = fneg float %v300
  %v309 = fmul contract float %v308, %v110
  %v310 = fmul contract float %v280, %v309
  %v311 = fmul contract float %v281, %v309
  %v312 = fmul contract float %v282, %v309
  %v313 = insertvalue { float, float, float } undef, float %v310, 0
  %v314 = insertvalue { float, float, float } %v313, float %v311, 1
  %v315 = insertvalue { float, float, float } %v314, float %v312, 2
  %v316 = fadd contract float %v302, %v310
  %v317 = fadd contract float %v303, %v311
  %v318 = fadd contract float %v304, %v312
  %v319 = insertvalue { float, float, float } undef, float %v316, 0
  %v320 = insertvalue { float, float, float } %v319, float %v317, 1
  %v321 = insertvalue { float, float, float } %v320, float %v318, 2
  %v322 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v49, i32 0, i32 3
  %v323 = load float, ptr %v322, align 4
  %v324 = fmul contract float %v308, %v323
  %v325 = fmul contract float %v324, %v111
  %v326 = fmul contract float %v284, %v325
  %v327 = fmul contract float %v286, %v325
  %v328 = fmul contract float %v288, %v325
  %v329 = fmul contract float %v166, %v318
  %v330 = fmul contract float %v317, %v167
  %v331 = fsub contract float %v329, %v330
  %v332 = fmul contract float %v167, %v316
  %v333 = fmul contract float %v318, %v165
  %v334 = fsub contract float %v332, %v333
  %v335 = fmul contract float %v165, %v317
  %v336 = fmul contract float %v316, %v166
  %v337 = fsub contract float %v335, %v336
  %v338 = fadd contract float %v331, %v326
  %v339 = fadd contract float %v334, %v327
  %v340 = fadd contract float %v337, %v328
  %v341 = insertvalue { float, float, float } undef, float %v338, 0
  %v342 = insertvalue { float, float, float } %v341, float %v339, 1
  %v343 = insertvalue { float, float, float } %v342, float %v340, 2
  %v344 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } undef, { float, float, float } %v321, 0
  %v345 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v344, { float, float, float } %v343, 1
  %v346 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v345, { float, float, float } %v307, 2
  %v347 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v346, { float, float, float } %v315, 3
  %v348 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v347, float %v108, 4
  %v349 = insertvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v348, float %v273, 5
  %v350 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 0, 0
  %v351 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 0, 1
  %v352 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 0, 2
  %v353 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 1, 0
  %v354 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 1, 1
  %v355 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 1, 2
  %v356 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 2, 0
  %v357 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 2, 1
  %v358 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 2, 2
  %v359 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 3, 0
  %v360 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 3, 1
  %v361 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 3, 2
  %v362 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 4
  %v363 = extractvalue { { float, float, float }, { float, float, float }, { float, float, float }, { float, float, float }, float, float } %v349, 5
  br label %bb4
}

define { float, float, float } @glamx__Quat__mul_vec3(float %v0, float %v1, float %v2, float %v3, float %v4, float %v5, float %v6) #0 {
entry:
  %v7 = insertvalue { float, float, float, float } undef, float %v0, 0
  %v8 = insertvalue { float, float, float, float } %v7, float %v1, 1
  %v9 = insertvalue { float, float, float, float } %v8, float %v2, 2
  %v10 = insertvalue { float, float, float, float } %v9, float %v3, 3
  %v11 = insertvalue { float, float, float } undef, float %v4, 0
  %v12 = insertvalue { float, float, float } %v11, float %v5, 1
  %v13 = insertvalue { float, float, float } %v12, float %v6, 2
  br label %bb0
bb0:
  %v14 = phi { float, float, float, float } [ %v10, %entry ]
  %v15 = phi { float, float, float } [ %v13, %entry ]
  %v16 = alloca { float, float, float, float }, align 4
  %v17 = alloca { float, float, float }, align 4
  store { float, float, float, float } %v14, ptr %v16, align 4
  store { float, float, float } %v15, ptr %v17, align 4
  %v18 = getelementptr inbounds { float, float, float, float }, ptr %v16, i32 0, i32 3
  %v19 = load float, ptr %v18, align 4
  %v20 = getelementptr inbounds { float, float, float, float }, ptr %v16, i32 0, i32 0
  %v21 = load float, ptr %v20, align 4
  %v22 = getelementptr inbounds { float, float, float, float }, ptr %v16, i32 0, i32 1
  %v23 = load float, ptr %v22, align 4
  %v24 = getelementptr inbounds { float, float, float, float }, ptr %v16, i32 0, i32 2
  %v25 = load float, ptr %v24, align 4
  %v26 = fmul contract float %v21, %v21
  %v27 = fmul contract float %v23, %v23
  %v28 = fadd contract float %v26, %v27
  %v29 = fmul contract float %v25, %v25
  %v30 = fadd contract float %v28, %v29
  %v31 = getelementptr inbounds { float, float, float }, ptr %v17, i32 0, i32 0
  %v32 = load float, ptr %v31, align 4
  %v33 = getelementptr inbounds { float, float, float }, ptr %v17, i32 0, i32 1
  %v34 = load float, ptr %v33, align 4
  %v35 = getelementptr inbounds { float, float, float }, ptr %v17, i32 0, i32 2
  %v36 = load float, ptr %v35, align 4
  %v37 = fmul contract float %v19, %v19
  %v38 = fsub contract float %v37, %v30
  %v39 = fmul contract float %v32, %v38
  %v40 = fmul contract float %v34, %v38
  %v41 = fmul contract float %v36, %v38
  %v42 = fmul contract float %v32, %v21
  %v43 = fmul contract float %v34, %v23
  %v44 = fadd contract float %v42, %v43
  %v45 = fmul contract float %v36, %v25
  %v46 = fadd contract float %v44, %v45
  %v47 = fmul contract float %v46, 2.0
  %v48 = fmul contract float %v21, %v47
  %v49 = fmul contract float %v23, %v47
  %v50 = fmul contract float %v25, %v47
  %v51 = fadd contract float %v39, %v48
  %v52 = fadd contract float %v40, %v49
  %v53 = fadd contract float %v41, %v50
  %v54 = fmul contract float %v23, %v36
  %v55 = fmul contract float %v34, %v25
  %v56 = fsub contract float %v54, %v55
  %v57 = fmul contract float %v25, %v32
  %v58 = fmul contract float %v36, %v21
  %v59 = fsub contract float %v57, %v58
  %v60 = fmul contract float %v21, %v34
  %v61 = fmul contract float %v32, %v23
  %v62 = fsub contract float %v60, %v61
  %v63 = fmul contract float %v19, 2.0
  %v64 = fmul contract float %v56, %v63
  %v65 = fmul contract float %v59, %v63
  %v66 = fmul contract float %v62, %v63
  %v67 = fadd contract float %v51, %v64
  %v68 = fadd contract float %v52, %v65
  %v69 = fadd contract float %v53, %v66
  %v70 = insertvalue { float, float, float } undef, float %v67, 0
  %v71 = insertvalue { float, float, float } %v70, float %v68, 1
  %v72 = insertvalue { float, float, float } %v71, float %v69, 2
  ret { float, float, float } %v72
}

define { float, float, float, float } @glamx__Quat__mul_quat(float %v0, float %v1, float %v2, float %v3, float %v4, float %v5, float %v6, float %v7) #0 {
entry:
  %v8 = insertvalue { float, float, float, float } undef, float %v0, 0
  %v9 = insertvalue { float, float, float, float } %v8, float %v1, 1
  %v10 = insertvalue { float, float, float, float } %v9, float %v2, 2
  %v11 = insertvalue { float, float, float, float } %v10, float %v3, 3
  %v12 = insertvalue { float, float, float, float } undef, float %v4, 0
  %v13 = insertvalue { float, float, float, float } %v12, float %v5, 1
  %v14 = insertvalue { float, float, float, float } %v13, float %v6, 2
  %v15 = insertvalue { float, float, float, float } %v14, float %v7, 3
  br label %bb0
bb0:
  %v16 = phi { float, float, float, float } [ %v11, %entry ]
  %v17 = phi { float, float, float, float } [ %v15, %entry ]
  %v18 = alloca { float, float, float, float }, align 4
  %v19 = alloca { float, float, float, float }, align 4
  store { float, float, float, float } %v16, ptr %v18, align 4
  store { float, float, float, float } %v17, ptr %v19, align 4
  %v20 = getelementptr inbounds { float, float, float, float }, ptr %v18, i32 0, i32 0
  %v21 = load float, ptr %v20, align 4
  %v22 = getelementptr inbounds { float, float, float, float }, ptr %v18, i32 0, i32 1
  %v23 = load float, ptr %v22, align 4
  %v24 = getelementptr inbounds { float, float, float, float }, ptr %v18, i32 0, i32 2
  %v25 = load float, ptr %v24, align 4
  %v26 = getelementptr inbounds { float, float, float, float }, ptr %v18, i32 0, i32 3
  %v27 = load float, ptr %v26, align 4
  %v28 = getelementptr inbounds { float, float, float, float }, ptr %v19, i32 0, i32 0
  %v29 = load float, ptr %v28, align 4
  %v30 = getelementptr inbounds { float, float, float, float }, ptr %v19, i32 0, i32 1
  %v31 = load float, ptr %v30, align 4
  %v32 = getelementptr inbounds { float, float, float, float }, ptr %v19, i32 0, i32 2
  %v33 = load float, ptr %v32, align 4
  %v34 = getelementptr inbounds { float, float, float, float }, ptr %v19, i32 0, i32 3
  %v35 = load float, ptr %v34, align 4
  %v36 = fmul contract float %v27, %v29
  %v37 = fmul contract float %v21, %v35
  %v38 = fadd contract float %v36, %v37
  %v39 = fmul contract float %v23, %v33
  %v40 = fadd contract float %v38, %v39
  %v41 = fmul contract float %v25, %v31
  %v42 = fsub contract float %v40, %v41
  %v43 = fmul contract float %v27, %v31
  %v44 = fmul contract float %v21, %v33
  %v45 = fsub contract float %v43, %v44
  %v46 = fmul contract float %v23, %v35
  %v47 = fadd contract float %v45, %v46
  %v48 = fmul contract float %v25, %v29
  %v49 = fadd contract float %v47, %v48
  %v50 = fmul contract float %v27, %v33
  %v51 = fmul contract float %v21, %v31
  %v52 = fadd contract float %v50, %v51
  %v53 = fmul contract float %v23, %v29
  %v54 = fsub contract float %v52, %v53
  %v55 = fmul contract float %v25, %v35
  %v56 = fadd contract float %v54, %v55
  %v57 = fmul contract float %v27, %v35
  %v58 = fmul contract float %v21, %v29
  %v59 = fsub contract float %v57, %v58
  %v60 = fmul contract float %v23, %v31
  %v61 = fsub contract float %v59, %v60
  %v62 = fmul contract float %v25, %v33
  %v63 = fsub contract float %v61, %v62
  %v64 = insertvalue { float, float, float, float } undef, float %v42, 0
  %v65 = insertvalue { float, float, float, float } %v64, float %v49, 1
  %v66 = insertvalue { float, float, float, float } %v65, float %v56, 2
  %v67 = insertvalue { float, float, float, float } %v66, float %v63, 3
  ret { float, float, float, float } %v67
}

declare float @__nv_sinf(float)
declare float @__nv_cosf(float)

define { float, float, float } @nexus_aero_model3d__coefficients(float %v0, ptr %v1) #0 {
entry:
  br label %bb0
bb0:
  %v2 = phi float [ %v0, %entry ]
  %v3 = phi ptr [ %v1, %entry ]
  %v4 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 9
  %v5 = load float, ptr %v4, align 4
  %v6 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 10
  %v7 = load float, ptr %v6, align 4
  %v8 = call float @nexus_aero_model3d__blend(float %v2, float %v5, float %v7) #0
  br label %bb1
bb1:
  %v9 = call float @__nv_sinf(float %v2) #0
  br label %bb2
bb2:
  %v10 = call float @__nv_cosf(float %v2) #0
  br label %bb3
bb3:
  %v11 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 4
  %v12 = load float, ptr %v11, align 4
  %v13 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 5
  %v14 = load float, ptr %v13, align 4
  %v15 = fmul contract float %v14, %v2
  %v16 = fadd contract float %v12, %v15
  %v17 = fsub contract float 1.0, %v8
  %v18 = fmul contract float %v17, %v16
  %v19 = fmul contract float %v8, 2.0
  %v20 = fmul contract float %v19, %v9
  %v21 = fmul contract float %v20, %v10
  %v22 = fadd contract float %v18, %v21
  %v23 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 6
  %v24 = load float, ptr %v23, align 4
  %v25 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 7
  %v26 = load float, ptr %v25, align 4
  %v27 = fmul contract float %v17, %v26
  %v28 = fmul contract float %v27, %v16
  %v29 = fmul contract float %v28, %v16
  %v30 = fadd contract float %v24, %v29
  %v31 = fmul contract float %v20, %v9
  %v32 = fadd contract float %v30, %v31
  %v33 = getelementptr inbounds { { float, float, float, float }, { float, float, float }, float, float, float, float, float, float, float, float, float, i32, float, [2 x i32] }, ptr %v3, i32 0, i32 8
  %v34 = load float, ptr %v33, align 4
  %v35 = fmul contract float %v17, %v34
  %v36 = insertvalue { float, float, float } undef, float %v22, 0
  %v37 = insertvalue { float, float, float } %v36, float %v32, 1
  %v38 = insertvalue { float, float, float } %v37, float %v35, 2
  ret { float, float, float } %v38
}

define float @nexus_aero_model3d__blend(float %v0, float %v1, float %v2) #0 {
entry:
  br label %bb0
bb0:
  %v3 = phi float [ %v0, %entry ]
  %v4 = phi float [ %v1, %entry ]
  %v5 = phi float [ %v2, %entry ]
  %v6 = fneg float %v5
  %v7 = fsub contract float %v3, %v4
  %v8 = fmul contract float %v6, %v7
  %v9 = call float @core__f32___impl_f32___clamp(float %v8, float -80.0, float 80.0) #0
  br label %bb1
bb1:
  %v10 = call float @__nv_expf(float %v9) #0
  br label %bb3
bb2:
  %v11 = call float @__nv_expf(float %v14) #0
  br label %bb4
bb3:
  %v12 = fadd contract float %v3, %v4
  %v13 = fmul contract float %v5, %v12
  %v14 = call float @core__f32___impl_f32___clamp(float %v13, float -80.0, float 80.0) #0
  br label %bb2
bb4:
  %v15 = fadd contract float 1.0, %v10
  %v16 = fadd contract float %v15, %v11
  %v17 = fadd contract float 1.0, %v11
  %v18 = fmul contract float %v15, %v17
  %v19 = fdiv contract float %v16, %v18
  ret float %v19
}

define float @core__f32___impl_f32___clamp(float %v0, float %v1, float %v2) #0 {
entry:
  br label %bb0
bb0:
  %v3 = phi float [ %v0, %entry ]
  %v4 = phi float [ %v1, %entry ]
  %v5 = phi float [ %v2, %entry ]
  %v6 = fcmp ole float %v4, %v5
  %v7 = xor i1 %v6, 1
  br i1 %v7, label %bb2, label %bb1
bb1:
  %v8 = fcmp olt float %v3, %v4
  %v9 = xor i1 %v8, 1
  br i1 %v9, label %bb4, label %bb3
bb2:
  call void asm sideeffect "trap;", ""()
  unreachable
bb3:
  br label %bb5
bb4:
  br label %bb5
bb5:
  %v11 = phi float [ %v4, %bb3 ], [ %v3, %bb4 ]
  %v12 = fcmp ogt float %v11, %v5
  %v13 = xor i1 %v12, 1
  br i1 %v13, label %bb7, label %bb6
bb6:
  br label %bb8
bb7:
  br label %bb8
bb8:
  %v14 = phi float [ %v5, %bb6 ], [ %v11, %bb7 ]
  ret float %v14
}


@llvm.used = appending global [1 x ptr] [ptr @gpu_aero_probe_cuda_entry_8023f443f9ff91d4], section "llvm.metadata"

attributes #0 = { convergent }
