; ModuleID = '/home/mingya/zero_dce/zero_dce_prj/solution1/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"struct.ap_uint<32>" = type { %"struct.ap_int_base<32, false>" }
%"struct.ap_int_base<32, false>" = type { %"struct.ssdm_int<32, false>" }
%"struct.ssdm_int<32, false>" = type { i32 }
%"struct.ap_uint<128>" = type { %"struct.ap_int_base<128, false>" }
%"struct.ap_int_base<128, false>" = type { %"struct.ssdm_int<128, false>" }
%"struct.ssdm_int<128, false>" = type { i128 }

; Function Attrs: noinline
define void @apatb_zero_dce_accel_ir(%"struct.ap_uint<32>"* noalias nocapture nonnull readonly "maxi" %in_img, %"struct.ap_uint<32>"* noalias nocapture nonnull "maxi" %out_img, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %lowres_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x1_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x2_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x3_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x4_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x5_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %x6_store_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %curve_buf_low_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %curve_buf_high_ddr, %"struct.ap_uint<128>"* noalias nocapture nonnull "maxi" %img_buf_ddr, i32 %height, i32 %width) local_unnamed_addr #0 {
entry:
  %0 = bitcast %"struct.ap_uint<32>"* %in_img to [345600 x %"struct.ap_uint<32>"]*
  %1 = call i8* @malloc(i64 1382400)
  %in_img_copy = bitcast i8* %1 to [345600 x i32]*
  %2 = bitcast %"struct.ap_uint<32>"* %out_img to [345600 x %"struct.ap_uint<32>"]*
  %3 = call i8* @malloc(i64 1382400)
  %out_img_copy = bitcast i8* %3 to [345600 x i32]*
  %4 = bitcast %"struct.ap_uint<128>"* %lowres_ddr to [153600 x %"struct.ap_uint<128>"]*
  %5 = call i8* @malloc(i64 2457600)
  %lowres_ddr_copy = bitcast i8* %5 to [153600 x i128]*
  %6 = bitcast %"struct.ap_uint<128>"* %x1_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %7 = call i8* @malloc(i64 2457600)
  %x1_store_ddr_copy = bitcast i8* %7 to [153600 x i128]*
  %8 = bitcast %"struct.ap_uint<128>"* %x2_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %9 = call i8* @malloc(i64 2457600)
  %x2_store_ddr_copy = bitcast i8* %9 to [153600 x i128]*
  %10 = bitcast %"struct.ap_uint<128>"* %x3_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %11 = call i8* @malloc(i64 2457600)
  %x3_store_ddr_copy = bitcast i8* %11 to [153600 x i128]*
  %12 = bitcast %"struct.ap_uint<128>"* %x4_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %13 = call i8* @malloc(i64 2457600)
  %x4_store_ddr_copy = bitcast i8* %13 to [153600 x i128]*
  %14 = bitcast %"struct.ap_uint<128>"* %x5_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %15 = call i8* @malloc(i64 2457600)
  %x5_store_ddr_copy = bitcast i8* %15 to [153600 x i128]*
  %16 = bitcast %"struct.ap_uint<128>"* %x6_store_ddr to [153600 x %"struct.ap_uint<128>"]*
  %17 = call i8* @malloc(i64 2457600)
  %x6_store_ddr_copy = bitcast i8* %17 to [153600 x i128]*
  %18 = bitcast %"struct.ap_uint<128>"* %curve_buf_low_ddr to [28800 x %"struct.ap_uint<128>"]*
  %19 = call i8* @malloc(i64 460800)
  %curve_buf_low_ddr_copy = bitcast i8* %19 to [28800 x i128]*
  %20 = bitcast %"struct.ap_uint<128>"* %curve_buf_high_ddr to [345600 x %"struct.ap_uint<128>"]*
  %21 = call i8* @malloc(i64 5529600)
  %curve_buf_high_ddr_copy = bitcast i8* %21 to [345600 x i128]*
  %22 = bitcast %"struct.ap_uint<128>"* %img_buf_ddr to [345600 x %"struct.ap_uint<128>"]*
  %23 = call i8* @malloc(i64 5529600)
  %img_buf_ddr_copy = bitcast i8* %23 to [345600 x i128]*
  call fastcc void @copy_in([345600 x %"struct.ap_uint<32>"]* nonnull %0, [345600 x i32]* %in_img_copy, [345600 x %"struct.ap_uint<32>"]* nonnull %2, [345600 x i32]* %out_img_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %4, [153600 x i128]* %lowres_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %6, [153600 x i128]* %x1_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %8, [153600 x i128]* %x2_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %10, [153600 x i128]* %x3_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %12, [153600 x i128]* %x4_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %14, [153600 x i128]* %x5_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* nonnull %16, [153600 x i128]* %x6_store_ddr_copy, [28800 x %"struct.ap_uint<128>"]* nonnull %18, [28800 x i128]* %curve_buf_low_ddr_copy, [345600 x %"struct.ap_uint<128>"]* nonnull %20, [345600 x i128]* %curve_buf_high_ddr_copy, [345600 x %"struct.ap_uint<128>"]* nonnull %22, [345600 x i128]* %img_buf_ddr_copy)
  call void @apatb_zero_dce_accel_hw([345600 x i32]* %in_img_copy, [345600 x i32]* %out_img_copy, [153600 x i128]* %lowres_ddr_copy, [153600 x i128]* %x1_store_ddr_copy, [153600 x i128]* %x2_store_ddr_copy, [153600 x i128]* %x3_store_ddr_copy, [153600 x i128]* %x4_store_ddr_copy, [153600 x i128]* %x5_store_ddr_copy, [153600 x i128]* %x6_store_ddr_copy, [28800 x i128]* %curve_buf_low_ddr_copy, [345600 x i128]* %curve_buf_high_ddr_copy, [345600 x i128]* %img_buf_ddr_copy, i32 %height, i32 %width)
  call void @copy_back([345600 x %"struct.ap_uint<32>"]* %0, [345600 x i32]* %in_img_copy, [345600 x %"struct.ap_uint<32>"]* %2, [345600 x i32]* %out_img_copy, [153600 x %"struct.ap_uint<128>"]* %4, [153600 x i128]* %lowres_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %6, [153600 x i128]* %x1_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %8, [153600 x i128]* %x2_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %10, [153600 x i128]* %x3_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %12, [153600 x i128]* %x4_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %14, [153600 x i128]* %x5_store_ddr_copy, [153600 x %"struct.ap_uint<128>"]* %16, [153600 x i128]* %x6_store_ddr_copy, [28800 x %"struct.ap_uint<128>"]* %18, [28800 x i128]* %curve_buf_low_ddr_copy, [345600 x %"struct.ap_uint<128>"]* %20, [345600 x i128]* %curve_buf_high_ddr_copy, [345600 x %"struct.ap_uint<128>"]* %22, [345600 x i128]* %img_buf_ddr_copy)
  call void @free(i8* %1)
  call void @free(i8* %3)
  call void @free(i8* %5)
  call void @free(i8* %7)
  call void @free(i8* %9)
  call void @free(i8* %11)
  call void @free(i8* %13)
  call void @free(i8* %15)
  call void @free(i8* %17)
  call void @free(i8* %19)
  call void @free(i8* %21)
  call void @free(i8* %23)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_in([345600 x %"struct.ap_uint<32>"]* readonly "unpacked"="0", [345600 x i32]* nocapture "unpacked"="1.0", [345600 x %"struct.ap_uint<32>"]* readonly "unpacked"="2", [345600 x i32]* nocapture "unpacked"="3.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="4", [153600 x i128]* nocapture "unpacked"="5.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="6", [153600 x i128]* nocapture "unpacked"="7.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="8", [153600 x i128]* nocapture "unpacked"="9.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="10", [153600 x i128]* nocapture "unpacked"="11.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="12", [153600 x i128]* nocapture "unpacked"="13.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="14", [153600 x i128]* nocapture "unpacked"="15.0", [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="16", [153600 x i128]* nocapture "unpacked"="17.0", [28800 x %"struct.ap_uint<128>"]* readonly "unpacked"="18", [28800 x i128]* nocapture "unpacked"="19.0", [345600 x %"struct.ap_uint<128>"]* readonly "unpacked"="20", [345600 x i128]* nocapture "unpacked"="21.0", [345600 x %"struct.ap_uint<128>"]* readonly "unpacked"="22", [345600 x i128]* nocapture "unpacked"="23.0") unnamed_addr #1 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>.264"([345600 x i32]* %1, [345600 x %"struct.ap_uint<32>"]* %0)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>.264"([345600 x i32]* %3, [345600 x %"struct.ap_uint<32>"]* %2)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %5, [153600 x %"struct.ap_uint<128>"]* %4)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %7, [153600 x %"struct.ap_uint<128>"]* %6)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %9, [153600 x %"struct.ap_uint<128>"]* %8)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %11, [153600 x %"struct.ap_uint<128>"]* %10)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %13, [153600 x %"struct.ap_uint<128>"]* %12)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %15, [153600 x %"struct.ap_uint<128>"]* %14)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* %17, [153600 x %"struct.ap_uint<128>"]* %16)
  call fastcc void @"onebyonecpy_hls.p0a28800struct.ap_uint<128>"([28800 x i128]* %19, [28800 x %"struct.ap_uint<128>"]* %18)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>.161"([345600 x i128]* %21, [345600 x %"struct.ap_uint<128>"]* %20)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>.161"([345600 x i128]* %23, [345600 x %"struct.ap_uint<128>"]* %22)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a28800struct.ap_uint<128>"([28800 x i128]* nocapture "unpacked"="0.0" %dst, [28800 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [28800 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a28800struct.ap_uint<128>"([28800 x i128]* %dst, [28800 x %"struct.ap_uint<128>"]* nonnull %src, i64 28800)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a28800struct.ap_uint<128>"([28800 x i128]* nocapture "unpacked"="0.0" %dst, [28800 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [28800 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [28800 x %"struct.ap_uint<128>"], [28800 x %"struct.ap_uint<128>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [28800 x i128], [28800 x i128]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* %dst, [345600 x %"struct.ap_uint<128>"]* readonly %src, i64 %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<128>"]* %src, null
  %1 = icmp eq [345600 x %"struct.ap_uint<128>"]* %dst, null
  %2 = or i1 %1, %0
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond7 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond7, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx8 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [345600 x %"struct.ap_uint<128>"], [345600 x %"struct.ap_uint<128>"]* %src, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [345600 x %"struct.ap_uint<128>"], [345600 x %"struct.ap_uint<128>"]* %dst, i64 0, i64 %for.loop.idx8, i32 0, i32 0, i32 0
  %3 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %3, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx8, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_out([345600 x %"struct.ap_uint<32>"]* "unpacked"="0", [345600 x i32]* nocapture readonly "unpacked"="1.0", [345600 x %"struct.ap_uint<32>"]* "unpacked"="2", [345600 x i32]* nocapture readonly "unpacked"="3.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="4", [153600 x i128]* nocapture readonly "unpacked"="5.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="6", [153600 x i128]* nocapture readonly "unpacked"="7.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="8", [153600 x i128]* nocapture readonly "unpacked"="9.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="10", [153600 x i128]* nocapture readonly "unpacked"="11.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="12", [153600 x i128]* nocapture readonly "unpacked"="13.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="14", [153600 x i128]* nocapture readonly "unpacked"="15.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="16", [153600 x i128]* nocapture readonly "unpacked"="17.0", [28800 x %"struct.ap_uint<128>"]* "unpacked"="18", [28800 x i128]* nocapture readonly "unpacked"="19.0", [345600 x %"struct.ap_uint<128>"]* "unpacked"="20", [345600 x i128]* nocapture readonly "unpacked"="21.0", [345600 x %"struct.ap_uint<128>"]* "unpacked"="22", [345600 x i128]* nocapture readonly "unpacked"="23.0") unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>"([345600 x %"struct.ap_uint<32>"]* %0, [345600 x i32]* %1)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>"([345600 x %"struct.ap_uint<32>"]* %2, [345600 x i32]* %3)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %4, [153600 x i128]* %5)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %6, [153600 x i128]* %7)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %8, [153600 x i128]* %9)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %10, [153600 x i128]* %11)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %12, [153600 x i128]* %13)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %14, [153600 x i128]* %15)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %16, [153600 x i128]* %17)
  call fastcc void @"onebyonecpy_hls.p0a28800struct.ap_uint<128>.175"([28800 x %"struct.ap_uint<128>"]* %18, [28800 x i128]* %19)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* %20, [345600 x i128]* %21)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* %22, [345600 x i128]* %23)
  ret void
}

declare i8* @malloc(i64) local_unnamed_addr

declare void @free(i8*) local_unnamed_addr

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [345600 x i128]* nocapture readonly "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a345600struct.ap_uint<128>.157"([345600 x %"struct.ap_uint<128>"]* nonnull %dst, [345600 x i128]* %src, i64 345600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a345600struct.ap_uint<128>.157"([345600 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [345600 x i128]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [345600 x i128], [345600 x i128]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [345600 x %"struct.ap_uint<128>"], [345600 x %"struct.ap_uint<128>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>.161"([345600 x i128]* nocapture "unpacked"="0.0" %dst, [345600 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a345600struct.ap_uint<128>.164"([345600 x i128]* %dst, [345600 x %"struct.ap_uint<128>"]* nonnull %src, i64 345600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a345600struct.ap_uint<128>.164"([345600 x i128]* nocapture "unpacked"="0.0" %dst, [345600 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [345600 x %"struct.ap_uint<128>"], [345600 x %"struct.ap_uint<128>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [345600 x i128], [345600 x i128]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a28800struct.ap_uint<128>.175"([28800 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [28800 x i128]* nocapture readonly "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [28800 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a28800struct.ap_uint<128>.178"([28800 x %"struct.ap_uint<128>"]* nonnull %dst, [28800 x i128]* %src, i64 28800)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a28800struct.ap_uint<128>.178"([28800 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [28800 x i128]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [28800 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [28800 x i128], [28800 x i128]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [28800 x %"struct.ap_uint<128>"], [28800 x %"struct.ap_uint<128>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>.190"([153600 x i128]* nocapture "unpacked"="0.0" %dst, [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [153600 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a153600struct.ap_uint<128>.193"([153600 x i128]* %dst, [153600 x %"struct.ap_uint<128>"]* nonnull %src, i64 153600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a153600struct.ap_uint<128>.193"([153600 x i128]* nocapture "unpacked"="0.0" %dst, [153600 x %"struct.ap_uint<128>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [153600 x %"struct.ap_uint<128>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [153600 x %"struct.ap_uint<128>"], [153600 x %"struct.ap_uint<128>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [153600 x i128], [153600 x i128]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [153600 x i128]* nocapture readonly "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [153600 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a153600struct.ap_uint<128>.200"([153600 x %"struct.ap_uint<128>"]* nonnull %dst, [153600 x i128]* %src, i64 153600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a153600struct.ap_uint<128>.200"([153600 x %"struct.ap_uint<128>"]* "unpacked"="0" %dst, [153600 x i128]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [153600 x %"struct.ap_uint<128>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [153600 x i128], [153600 x i128]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [153600 x %"struct.ap_uint<128>"], [153600 x %"struct.ap_uint<128>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i128, i128* %src.addr.0.0.05, align 16
  store i128 %1, i128* %dst.addr.0.0.06, align 16
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>"([345600 x %"struct.ap_uint<32>"]* "unpacked"="0" %dst, [345600 x i32]* nocapture readonly "unpacked"="1.0" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<32>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a345600struct.ap_uint<32>.260"([345600 x %"struct.ap_uint<32>"]* nonnull %dst, [345600 x i32]* %src, i64 345600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a345600struct.ap_uint<32>.260"([345600 x %"struct.ap_uint<32>"]* "unpacked"="0" %dst, [345600 x i32]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<32>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [345600 x i32], [345600 x i32]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [345600 x %"struct.ap_uint<32>"], [345600 x %"struct.ap_uint<32>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>.264"([345600 x i32]* nocapture "unpacked"="0.0" %dst, [345600 x %"struct.ap_uint<32>"]* readonly "unpacked"="1" %src) unnamed_addr #2 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<32>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a345600struct.ap_uint<32>.267"([345600 x i32]* %dst, [345600 x %"struct.ap_uint<32>"]* nonnull %src, i64 345600)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a345600struct.ap_uint<32>.267"([345600 x i32]* nocapture "unpacked"="0.0" %dst, [345600 x %"struct.ap_uint<32>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #3 {
entry:
  %0 = icmp eq [345600 x %"struct.ap_uint<32>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [345600 x %"struct.ap_uint<32>"], [345600 x %"struct.ap_uint<32>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [345600 x i32], [345600 x i32]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

declare void @apatb_zero_dce_accel_hw([345600 x i32]*, [345600 x i32]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [28800 x i128]*, [345600 x i128]*, [345600 x i128]*, i32, i32)

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @copy_back([345600 x %"struct.ap_uint<32>"]* "unpacked"="0", [345600 x i32]* nocapture readonly "unpacked"="1.0", [345600 x %"struct.ap_uint<32>"]* "unpacked"="2", [345600 x i32]* nocapture readonly "unpacked"="3.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="4", [153600 x i128]* nocapture readonly "unpacked"="5.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="6", [153600 x i128]* nocapture readonly "unpacked"="7.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="8", [153600 x i128]* nocapture readonly "unpacked"="9.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="10", [153600 x i128]* nocapture readonly "unpacked"="11.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="12", [153600 x i128]* nocapture readonly "unpacked"="13.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="14", [153600 x i128]* nocapture readonly "unpacked"="15.0", [153600 x %"struct.ap_uint<128>"]* "unpacked"="16", [153600 x i128]* nocapture readonly "unpacked"="17.0", [28800 x %"struct.ap_uint<128>"]* "unpacked"="18", [28800 x i128]* nocapture readonly "unpacked"="19.0", [345600 x %"struct.ap_uint<128>"]* "unpacked"="20", [345600 x i128]* nocapture readonly "unpacked"="21.0", [345600 x %"struct.ap_uint<128>"]* "unpacked"="22", [345600 x i128]* nocapture readonly "unpacked"="23.0") unnamed_addr #4 {
entry:
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<32>"([345600 x %"struct.ap_uint<32>"]* %2, [345600 x i32]* %3)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %4, [153600 x i128]* %5)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %6, [153600 x i128]* %7)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %8, [153600 x i128]* %9)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %10, [153600 x i128]* %11)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %12, [153600 x i128]* %13)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %14, [153600 x i128]* %15)
  call fastcc void @"onebyonecpy_hls.p0a153600struct.ap_uint<128>"([153600 x %"struct.ap_uint<128>"]* %16, [153600 x i128]* %17)
  call fastcc void @"onebyonecpy_hls.p0a28800struct.ap_uint<128>.175"([28800 x %"struct.ap_uint<128>"]* %18, [28800 x i128]* %19)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* %20, [345600 x i128]* %21)
  call fastcc void @"onebyonecpy_hls.p0a345600struct.ap_uint<128>"([345600 x %"struct.ap_uint<128>"]* %22, [345600 x i128]* %23)
  ret void
}

declare void @zero_dce_accel_hw_stub(%"struct.ap_uint<32>"* noalias nocapture nonnull readonly, %"struct.ap_uint<32>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, %"struct.ap_uint<128>"* noalias nocapture nonnull, i32, i32)

define void @zero_dce_accel_hw_stub_wrapper([345600 x i32]*, [345600 x i32]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [153600 x i128]*, [28800 x i128]*, [345600 x i128]*, [345600 x i128]*, i32, i32) #5 {
entry:
  %14 = call i8* @malloc(i64 1382400)
  %15 = bitcast i8* %14 to [345600 x %"struct.ap_uint<32>"]*
  %16 = call i8* @malloc(i64 1382400)
  %17 = bitcast i8* %16 to [345600 x %"struct.ap_uint<32>"]*
  %18 = call i8* @malloc(i64 2457600)
  %19 = bitcast i8* %18 to [153600 x %"struct.ap_uint<128>"]*
  %20 = call i8* @malloc(i64 2457600)
  %21 = bitcast i8* %20 to [153600 x %"struct.ap_uint<128>"]*
  %22 = call i8* @malloc(i64 2457600)
  %23 = bitcast i8* %22 to [153600 x %"struct.ap_uint<128>"]*
  %24 = call i8* @malloc(i64 2457600)
  %25 = bitcast i8* %24 to [153600 x %"struct.ap_uint<128>"]*
  %26 = call i8* @malloc(i64 2457600)
  %27 = bitcast i8* %26 to [153600 x %"struct.ap_uint<128>"]*
  %28 = call i8* @malloc(i64 2457600)
  %29 = bitcast i8* %28 to [153600 x %"struct.ap_uint<128>"]*
  %30 = call i8* @malloc(i64 2457600)
  %31 = bitcast i8* %30 to [153600 x %"struct.ap_uint<128>"]*
  %32 = call i8* @malloc(i64 460800)
  %33 = bitcast i8* %32 to [28800 x %"struct.ap_uint<128>"]*
  %34 = call i8* @malloc(i64 5529600)
  %35 = bitcast i8* %34 to [345600 x %"struct.ap_uint<128>"]*
  %36 = call i8* @malloc(i64 5529600)
  %37 = bitcast i8* %36 to [345600 x %"struct.ap_uint<128>"]*
  call void @copy_out([345600 x %"struct.ap_uint<32>"]* %15, [345600 x i32]* %0, [345600 x %"struct.ap_uint<32>"]* %17, [345600 x i32]* %1, [153600 x %"struct.ap_uint<128>"]* %19, [153600 x i128]* %2, [153600 x %"struct.ap_uint<128>"]* %21, [153600 x i128]* %3, [153600 x %"struct.ap_uint<128>"]* %23, [153600 x i128]* %4, [153600 x %"struct.ap_uint<128>"]* %25, [153600 x i128]* %5, [153600 x %"struct.ap_uint<128>"]* %27, [153600 x i128]* %6, [153600 x %"struct.ap_uint<128>"]* %29, [153600 x i128]* %7, [153600 x %"struct.ap_uint<128>"]* %31, [153600 x i128]* %8, [28800 x %"struct.ap_uint<128>"]* %33, [28800 x i128]* %9, [345600 x %"struct.ap_uint<128>"]* %35, [345600 x i128]* %10, [345600 x %"struct.ap_uint<128>"]* %37, [345600 x i128]* %11)
  %38 = bitcast [345600 x %"struct.ap_uint<32>"]* %15 to %"struct.ap_uint<32>"*
  %39 = bitcast [345600 x %"struct.ap_uint<32>"]* %17 to %"struct.ap_uint<32>"*
  %40 = bitcast [153600 x %"struct.ap_uint<128>"]* %19 to %"struct.ap_uint<128>"*
  %41 = bitcast [153600 x %"struct.ap_uint<128>"]* %21 to %"struct.ap_uint<128>"*
  %42 = bitcast [153600 x %"struct.ap_uint<128>"]* %23 to %"struct.ap_uint<128>"*
  %43 = bitcast [153600 x %"struct.ap_uint<128>"]* %25 to %"struct.ap_uint<128>"*
  %44 = bitcast [153600 x %"struct.ap_uint<128>"]* %27 to %"struct.ap_uint<128>"*
  %45 = bitcast [153600 x %"struct.ap_uint<128>"]* %29 to %"struct.ap_uint<128>"*
  %46 = bitcast [153600 x %"struct.ap_uint<128>"]* %31 to %"struct.ap_uint<128>"*
  %47 = bitcast [28800 x %"struct.ap_uint<128>"]* %33 to %"struct.ap_uint<128>"*
  %48 = bitcast [345600 x %"struct.ap_uint<128>"]* %35 to %"struct.ap_uint<128>"*
  %49 = bitcast [345600 x %"struct.ap_uint<128>"]* %37 to %"struct.ap_uint<128>"*
  call void @zero_dce_accel_hw_stub(%"struct.ap_uint<32>"* %38, %"struct.ap_uint<32>"* %39, %"struct.ap_uint<128>"* %40, %"struct.ap_uint<128>"* %41, %"struct.ap_uint<128>"* %42, %"struct.ap_uint<128>"* %43, %"struct.ap_uint<128>"* %44, %"struct.ap_uint<128>"* %45, %"struct.ap_uint<128>"* %46, %"struct.ap_uint<128>"* %47, %"struct.ap_uint<128>"* %48, %"struct.ap_uint<128>"* %49, i32 %12, i32 %13)
  call void @copy_in([345600 x %"struct.ap_uint<32>"]* %15, [345600 x i32]* %0, [345600 x %"struct.ap_uint<32>"]* %17, [345600 x i32]* %1, [153600 x %"struct.ap_uint<128>"]* %19, [153600 x i128]* %2, [153600 x %"struct.ap_uint<128>"]* %21, [153600 x i128]* %3, [153600 x %"struct.ap_uint<128>"]* %23, [153600 x i128]* %4, [153600 x %"struct.ap_uint<128>"]* %25, [153600 x i128]* %5, [153600 x %"struct.ap_uint<128>"]* %27, [153600 x i128]* %6, [153600 x %"struct.ap_uint<128>"]* %29, [153600 x i128]* %7, [153600 x %"struct.ap_uint<128>"]* %31, [153600 x i128]* %8, [28800 x %"struct.ap_uint<128>"]* %33, [28800 x i128]* %9, [345600 x %"struct.ap_uint<128>"]* %35, [345600 x i128]* %10, [345600 x %"struct.ap_uint<128>"]* %37, [345600 x i128]* %11)
  call void @free(i8* %14)
  call void @free(i8* %16)
  call void @free(i8* %18)
  call void @free(i8* %20)
  call void @free(i8* %22)
  call void @free(i8* %24)
  call void @free(i8* %26)
  call void @free(i8* %28)
  call void @free(i8* %30)
  call void @free(i8* %32)
  call void @free(i8* %34)
  call void @free(i8* %36)
  ret void
}

attributes #0 = { noinline "fpga.wrapper.func"="wrapper" }
attributes #1 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyin" }
attributes #2 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #3 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #4 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="copyout" }
attributes #5 = { "fpga.wrapper.func"="stub" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0, !0}
!llvm.module.flags = !{!1, !2, !3}
!blackbox_cfg = !{!4}

!0 = !{!"clang version 7.0.0 "}
!1 = !{i32 2, !"Dwarf Version", i32 4}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{}
