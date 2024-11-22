; ModuleID = 'demo.ll'
source_filename = "demo.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.device_wrapper = type { i32, i32, %struct.device_regs }
%struct.device_regs = type { i8*, i8*, i32*, i32*, i8*, i8* }

@dev_wrapper = common dso_local global %struct.device_wrapper zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [27 x i8] c"Memory allocation failed!\0A\00", align 1
@.str.1 = private unnamed_addr constant [17 x i8] c"a = %d, b = %d.\0A\00", align 1
@.str.2 = private unnamed_addr constant [20 x i8] c"Reg_char_ptr1 = %d\0A\00", align 1
@.str.3 = private unnamed_addr constant [19 x i8] c"Reg_int_ptr1 = %d\0A\00", align 1
@.str.4 = private unnamed_addr constant [25 x i8] c"Initializing device: %s\0A\00", align 1
@.str.5 = private unnamed_addr constant [12 x i8] c"demo_driver\00", align 1
@.str.6 = private unnamed_addr constant [31 x i8] c"\0AAfter modifying dev_wrapper:\0A\00", align 1
@.str.7 = private unnamed_addr constant [29 x i8] c"\0AAfter modifying registers:\0A\00", align 1
@.str.8 = private unnamed_addr constant [23 x i8] c"Device uninitialized.\0A\00", align 1

; Function Attrs: noinline nounwind uwtable
define dso_local void @init_device_wrapper() #0 !dbg !28 {
entry:
  store i32 1, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !31
  store i32 2, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !32
  %call = call noalias i8* @malloc(i64 1) #5, !dbg !33
  store i8* %call, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !34
  %call1 = call noalias i8* @malloc(i64 4) #5, !dbg !35
  %0 = bitcast i8* %call1 to i32*, !dbg !35
  store i32* %0, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !36
  %1 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !37
  %tobool = icmp ne i8* %1, null, !dbg !39
  br i1 %tobool, label %lor.lhs.false, label %if.then, !dbg !40

lor.lhs.false:                                    ; preds = %entry
  %2 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !41
  %tobool2 = icmp ne i32* %2, null, !dbg !42
  br i1 %tobool2, label %if.end, label %if.then, !dbg !43

if.then:                                          ; preds = %lor.lhs.false, %entry
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str, i64 0, i64 0)), !dbg !44
  call void @exit(i32 -1) #6, !dbg !46
  unreachable, !dbg !46

if.end:                                           ; preds = %lor.lhs.false
  %3 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !47
  store i8 1, i8* %3, align 1, !dbg !48
  %4 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !49
  store i32 4660, i32* %4, align 4, !dbg !50
  ret void, !dbg !51
}

; Function Attrs: nounwind
declare dso_local noalias i8* @malloc(i64) #1

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noreturn nounwind
declare dso_local void @exit(i32) #3

; Function Attrs: noinline nounwind uwtable
define dso_local void @print_device_values() #0 !dbg !52 {
entry:
  %0 = load i32, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !53
  %1 = load i32, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !54
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.1, i64 0, i64 0), i32 %0, i32 %1), !dbg !55
  %2 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !56
  %3 = load i8, i8* %2, align 1, !dbg !57
  %conv = sext i8 %3 to i32, !dbg !57
  %call1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @.str.2, i64 0, i64 0), i32 %conv), !dbg !58
  %4 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !59
  %5 = load i32, i32* %4, align 4, !dbg !60
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.3, i64 0, i64 0), i32 %5), !dbg !61
  ret void, !dbg !62
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @modify_device_wrapper(i32 %new_a, i32 %new_b) #0 !dbg !63 {
entry:
  call void @llvm.dbg.value(metadata i32 %new_a, metadata !66, metadata !DIExpression()), !dbg !67
  call void @llvm.dbg.value(metadata i32 %new_b, metadata !68, metadata !DIExpression()), !dbg !67
  store i32 %new_a, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !69
  store i32 %new_b, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !70
  ret void, !dbg !71
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @modify_device_registers(i8 signext %new_char_value, i32 %new_int_value) #0 !dbg !72 {
entry:
  call void @llvm.dbg.value(metadata i8 %new_char_value, metadata !75, metadata !DIExpression()), !dbg !76
  call void @llvm.dbg.value(metadata i32 %new_int_value, metadata !77, metadata !DIExpression()), !dbg !76
  %0 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !78
  store i8 %new_char_value, i8* %0, align 1, !dbg !79
  %1 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !80
  store i32 %new_int_value, i32* %1, align 4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_device_resources() #0 !dbg !83 {
entry:
  %0 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !84
  call void @free(i8* %0) #5, !dbg !85
  %1 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !86
  %2 = bitcast i32* %1 to i8*, !dbg !87
  call void @free(i8* %2) #5, !dbg !88
  ret void, !dbg !89
}

; Function Attrs: nounwind
declare dso_local void @free(i8*) #1

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main() #0 !dbg !90 {
entry:
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @.str.4, i64 0, i64 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.5, i64 0, i64 0)), !dbg !93
  call void @init_device_wrapper(), !dbg !94
  call void @print_device_values(), !dbg !95
  call void @modify_device_wrapper(i32 10, i32 20), !dbg !96
  %call1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @.str.6, i64 0, i64 0)), !dbg !97
  call void @print_device_values(), !dbg !98
  call void @modify_device_registers(i8 signext 5, i32 22136), !dbg !99
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @.str.7, i64 0, i64 0)), !dbg !100
  call void @print_device_values(), !dbg !101
  call void @free_device_resources(), !dbg !102
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.8, i64 0, i64 0)), !dbg !103
  ret i32 0, !dbg !104
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #4

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { noreturn nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind readnone speculatable willreturn }
attributes #5 = { nounwind }
attributes #6 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!24, !25, !26}
!llvm.ident = !{!27}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "dev_wrapper", scope: !2, file: !3, line: 21, type: !6, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 ", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "demo.c", directory: "/home/swb/drvana/test")
!4 = !{}
!5 = !{!0}
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_wrapper", file: !3, line: 15, size: 448, elements: !7)
!7 = !{!8, !10, !11}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !6, file: !3, line: 16, baseType: !9, size: 32)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !6, file: !3, line: 17, baseType: !9, size: 32, offset: 32)
!11 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !6, file: !3, line: 18, baseType: !12, size: 384, offset: 64)
!12 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "device_regs", file: !3, line: 6, size: 384, elements: !13)
!13 = !{!14, !17, !18, !20, !21, !23}
!14 = !DIDerivedType(tag: DW_TAG_member, name: "reg_char_ptr1", scope: !12, file: !3, line: 7, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!17 = !DIDerivedType(tag: DW_TAG_member, name: "reg_char_ptr2", scope: !12, file: !3, line: 8, baseType: !15, size: 64, offset: 64)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "reg_int_ptr1", scope: !12, file: !3, line: 9, baseType: !19, size: 64, offset: 128)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "reg_int_ptr2", scope: !12, file: !3, line: 10, baseType: !19, size: 64, offset: 192)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "reg_void_ptr1", scope: !12, file: !3, line: 11, baseType: !22, size: 64, offset: 256)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "reg_void_ptr2", scope: !12, file: !3, line: 12, baseType: !22, size: 64, offset: 320)
!24 = !{i32 7, !"Dwarf Version", i32 4}
!25 = !{i32 2, !"Debug Info Version", i32 3}
!26 = !{i32 1, !"wchar_size", i32 4}
!27 = !{!"clang version 10.0.1 "}
!28 = distinct !DISubprogram(name: "init_device_wrapper", scope: !3, file: !3, line: 23, type: !29, scopeLine: 24, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!29 = !DISubroutineType(types: !30)
!30 = !{null}
!31 = !DILocation(line: 25, column: 17, scope: !28)
!32 = !DILocation(line: 26, column: 17, scope: !28)
!33 = !DILocation(line: 27, column: 36, scope: !28)
!34 = !DILocation(line: 27, column: 34, scope: !28)
!35 = !DILocation(line: 28, column: 35, scope: !28)
!36 = !DILocation(line: 28, column: 33, scope: !28)
!37 = !DILocation(line: 30, column: 25, scope: !38)
!38 = distinct !DILexicalBlock(scope: !28, file: !3, line: 30, column: 7)
!39 = !DILocation(line: 30, column: 8, scope: !38)
!40 = !DILocation(line: 30, column: 39, scope: !38)
!41 = !DILocation(line: 30, column: 60, scope: !38)
!42 = !DILocation(line: 30, column: 43, scope: !38)
!43 = !DILocation(line: 30, column: 7, scope: !28)
!44 = !DILocation(line: 32, column: 5, scope: !45)
!45 = distinct !DILexicalBlock(scope: !38, file: !3, line: 31, column: 3)
!46 = !DILocation(line: 33, column: 5, scope: !45)
!47 = !DILocation(line: 36, column: 21, scope: !28)
!48 = !DILocation(line: 36, column: 35, scope: !28)
!49 = !DILocation(line: 37, column: 21, scope: !28)
!50 = !DILocation(line: 37, column: 34, scope: !28)
!51 = !DILocation(line: 38, column: 1, scope: !28)
!52 = distinct !DISubprogram(name: "print_device_values", scope: !3, file: !3, line: 40, type: !29, scopeLine: 41, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!53 = !DILocation(line: 42, column: 43, scope: !52)
!54 = !DILocation(line: 42, column: 58, scope: !52)
!55 = !DILocation(line: 42, column: 3, scope: !52)
!56 = !DILocation(line: 43, column: 52, scope: !52)
!57 = !DILocation(line: 43, column: 34, scope: !52)
!58 = !DILocation(line: 43, column: 3, scope: !52)
!59 = !DILocation(line: 44, column: 51, scope: !52)
!60 = !DILocation(line: 44, column: 33, scope: !52)
!61 = !DILocation(line: 44, column: 3, scope: !52)
!62 = !DILocation(line: 45, column: 1, scope: !52)
!63 = distinct !DISubprogram(name: "modify_device_wrapper", scope: !3, file: !3, line: 47, type: !64, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!64 = !DISubroutineType(types: !65)
!65 = !{null, !9, !9}
!66 = !DILocalVariable(name: "new_a", arg: 1, scope: !63, file: !3, line: 47, type: !9)
!67 = !DILocation(line: 0, scope: !63)
!68 = !DILocalVariable(name: "new_b", arg: 2, scope: !63, file: !3, line: 47, type: !9)
!69 = !DILocation(line: 49, column: 17, scope: !63)
!70 = !DILocation(line: 50, column: 17, scope: !63)
!71 = !DILocation(line: 51, column: 1, scope: !63)
!72 = distinct !DISubprogram(name: "modify_device_registers", scope: !3, file: !3, line: 53, type: !73, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!73 = !DISubroutineType(types: !74)
!74 = !{null, !16, !9}
!75 = !DILocalVariable(name: "new_char_value", arg: 1, scope: !72, file: !3, line: 53, type: !16)
!76 = !DILocation(line: 0, scope: !72)
!77 = !DILocalVariable(name: "new_int_value", arg: 2, scope: !72, file: !3, line: 53, type: !9)
!78 = !DILocation(line: 55, column: 21, scope: !72)
!79 = !DILocation(line: 55, column: 35, scope: !72)
!80 = !DILocation(line: 56, column: 21, scope: !72)
!81 = !DILocation(line: 56, column: 34, scope: !72)
!82 = !DILocation(line: 57, column: 1, scope: !72)
!83 = distinct !DISubprogram(name: "free_device_resources", scope: !3, file: !3, line: 59, type: !29, scopeLine: 60, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!84 = !DILocation(line: 61, column: 25, scope: !83)
!85 = !DILocation(line: 61, column: 3, scope: !83)
!86 = !DILocation(line: 62, column: 25, scope: !83)
!87 = !DILocation(line: 62, column: 8, scope: !83)
!88 = !DILocation(line: 62, column: 3, scope: !83)
!89 = !DILocation(line: 63, column: 1, scope: !83)
!90 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 65, type: !91, scopeLine: 66, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!91 = !DISubroutineType(types: !92)
!92 = !{!9}
!93 = !DILocation(line: 67, column: 3, scope: !90)
!94 = !DILocation(line: 69, column: 3, scope: !90)
!95 = !DILocation(line: 71, column: 3, scope: !90)
!96 = !DILocation(line: 73, column: 3, scope: !90)
!97 = !DILocation(line: 74, column: 3, scope: !90)
!98 = !DILocation(line: 75, column: 3, scope: !90)
!99 = !DILocation(line: 77, column: 3, scope: !90)
!100 = !DILocation(line: 78, column: 3, scope: !90)
!101 = !DILocation(line: 79, column: 3, scope: !90)
!102 = !DILocation(line: 81, column: 3, scope: !90)
!103 = !DILocation(line: 83, column: 3, scope: !90)
!104 = !DILocation(line: 85, column: 3, scope: !90)
