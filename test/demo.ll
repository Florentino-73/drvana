; ModuleID = 'demo.c'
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
@.str.4 = private unnamed_addr constant [19 x i8] c"Reg_int_ptr2 = %d\0A\00", align 1
@.str.5 = private unnamed_addr constant [25 x i8] c"Initializing device: %s\0A\00", align 1
@.str.6 = private unnamed_addr constant [12 x i8] c"demo_driver\00", align 1
@.str.7 = private unnamed_addr constant [31 x i8] c"\0AAfter modifying dev_wrapper:\0A\00", align 1
@.str.8 = private unnamed_addr constant [29 x i8] c"\0AAfter modifying registers:\0A\00", align 1
@.str.9 = private unnamed_addr constant [23 x i8] c"Device uninitialized.\0A\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init_device_wrapper() #0 !dbg !28 {
entry:
  store i32 1, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !31
  store i32 2, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !32
  %call = call noalias i8* @malloc(i64 1) #5, !dbg !33
  store i8* %call, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !34
  %call1 = call noalias i8* @malloc(i64 4) #5, !dbg !35
  %0 = bitcast i8* %call1 to i32*, !dbg !35
  store i32* %0, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !36
  %call2 = call noalias i8* @malloc(i64 4) #5, !dbg !37
  %1 = bitcast i8* %call2 to i32*, !dbg !37
  store i32* %1, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 3), align 8, !dbg !38
  %2 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !39
  %tobool = icmp ne i8* %2, null, !dbg !41
  br i1 %tobool, label %lor.lhs.false, label %if.then, !dbg !42

lor.lhs.false:                                    ; preds = %entry
  %3 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !43
  %tobool3 = icmp ne i32* %3, null, !dbg !44
  br i1 %tobool3, label %if.end, label %if.then, !dbg !45

if.then:                                          ; preds = %lor.lhs.false, %entry
  %call4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([27 x i8], [27 x i8]* @.str, i64 0, i64 0)), !dbg !46
  call void @exit(i32 -1) #6, !dbg !48
  unreachable, !dbg !48

if.end:                                           ; preds = %lor.lhs.false
  %4 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !49
  store i8 1, i8* %4, align 1, !dbg !50
  %5 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !51
  store i32 4660, i32* %5, align 4, !dbg !52
  %6 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 3), align 8, !dbg !53
  store i32 22136, i32* %6, align 4, !dbg !54
  ret void, !dbg !55
}

; Function Attrs: nounwind
declare dso_local noalias i8* @malloc(i64) #1

declare dso_local i32 @printf(i8*, ...) #2

; Function Attrs: noreturn nounwind
declare dso_local void @exit(i32) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @print_device_values() #0 !dbg !56 {
entry:
  %0 = load i32, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !57
  %1 = load i32, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !58
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str.1, i64 0, i64 0), i32 %0, i32 %1), !dbg !59
  %2 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !60
  %3 = load i8, i8* %2, align 1, !dbg !61
  %conv = sext i8 %3 to i32, !dbg !61
  %call1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([20 x i8], [20 x i8]* @.str.2, i64 0, i64 0), i32 %conv), !dbg !62
  %4 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !63
  %5 = load i32, i32* %4, align 4, !dbg !64
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.3, i64 0, i64 0), i32 %5), !dbg !65
  %6 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 3), align 8, !dbg !66
  %7 = load i32, i32* %6, align 4, !dbg !67
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @.str.4, i64 0, i64 0), i32 %7), !dbg !68
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @modify_device_wrapper(i32 %new_a, i32 %new_b) #0 !dbg !70 {
entry:
  %new_a.addr = alloca i32, align 4
  %new_b.addr = alloca i32, align 4
  store i32 %new_a, i32* %new_a.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %new_a.addr, metadata !73, metadata !DIExpression()), !dbg !74
  store i32 %new_b, i32* %new_b.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %new_b.addr, metadata !75, metadata !DIExpression()), !dbg !76
  %0 = load i32, i32* %new_a.addr, align 4, !dbg !77
  store i32 %0, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 0), align 8, !dbg !78
  %1 = load i32, i32* %new_b.addr, align 4, !dbg !79
  store i32 %1, i32* getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 1), align 4, !dbg !80
  ret void, !dbg !81
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #4

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @modify_device_registers(i8 signext %new_char_value, i32 %new_int_value) #0 !dbg !82 {
entry:
  %new_char_value.addr = alloca i8, align 1
  %new_int_value.addr = alloca i32, align 4
  store i8 %new_char_value, i8* %new_char_value.addr, align 1
  call void @llvm.dbg.declare(metadata i8* %new_char_value.addr, metadata !85, metadata !DIExpression()), !dbg !86
  store i32 %new_int_value, i32* %new_int_value.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %new_int_value.addr, metadata !87, metadata !DIExpression()), !dbg !88
  %0 = load i8, i8* %new_char_value.addr, align 1, !dbg !89
  %1 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !90
  store i8 %0, i8* %1, align 1, !dbg !91
  %2 = load i32, i32* %new_int_value.addr, align 4, !dbg !92
  %3 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !93
  store i32 %2, i32* %3, align 4, !dbg !94
  ret void, !dbg !95
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @free_device_resources() #0 !dbg !96 {
entry:
  %0 = load i8*, i8** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 0), align 8, !dbg !97
  call void @free(i8* %0) #5, !dbg !98
  %1 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 2), align 8, !dbg !99
  %2 = bitcast i32* %1 to i8*, !dbg !100
  call void @free(i8* %2) #5, !dbg !101
  %3 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 3), align 8, !dbg !102
  %4 = bitcast i32* %3 to i8*, !dbg !103
  call void @free(i8* %4) #5, !dbg !104
  ret void, !dbg !105
}

; Function Attrs: nounwind
declare dso_local void @free(i8*) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !106 {
entry:
  %retval = alloca i32, align 4
  %temp_value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  %call = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([25 x i8], [25 x i8]* @.str.5, i64 0, i64 0), i8* getelementptr inbounds ([12 x i8], [12 x i8]* @.str.6, i64 0, i64 0)), !dbg !109
  call void @init_device_wrapper(), !dbg !110
  call void @print_device_values(), !dbg !111
  call void @llvm.dbg.declare(metadata i32* %temp_value, metadata !112, metadata !DIExpression()), !dbg !113
  store i32 39321, i32* %temp_value, align 4, !dbg !113
  %0 = load i32, i32* %temp_value, align 4, !dbg !114
  %1 = load i32*, i32** getelementptr inbounds (%struct.device_wrapper, %struct.device_wrapper* @dev_wrapper, i32 0, i32 2, i32 3), align 8, !dbg !115
  store i32 %0, i32* %1, align 4, !dbg !116
  call void @modify_device_wrapper(i32 10, i32 20), !dbg !117
  %call1 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([31 x i8], [31 x i8]* @.str.7, i64 0, i64 0)), !dbg !118
  call void @print_device_values(), !dbg !119
  call void @modify_device_registers(i8 signext 5, i32 22136), !dbg !120
  %call2 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([29 x i8], [29 x i8]* @.str.8, i64 0, i64 0)), !dbg !121
  call void @print_device_values(), !dbg !122
  call void @free_device_resources(), !dbg !123
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([23 x i8], [23 x i8]* @.str.9, i64 0, i64 0)), !dbg !124
  ret i32 0, !dbg !125
}

attributes #0 = { noinline nounwind optnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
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
!37 = !DILocation(line: 29, column: 35, scope: !28)
!38 = !DILocation(line: 29, column: 33, scope: !28)
!39 = !DILocation(line: 31, column: 25, scope: !40)
!40 = distinct !DILexicalBlock(scope: !28, file: !3, line: 31, column: 7)
!41 = !DILocation(line: 31, column: 8, scope: !40)
!42 = !DILocation(line: 31, column: 39, scope: !40)
!43 = !DILocation(line: 31, column: 60, scope: !40)
!44 = !DILocation(line: 31, column: 43, scope: !40)
!45 = !DILocation(line: 31, column: 7, scope: !28)
!46 = !DILocation(line: 33, column: 5, scope: !47)
!47 = distinct !DILexicalBlock(scope: !40, file: !3, line: 32, column: 3)
!48 = !DILocation(line: 34, column: 5, scope: !47)
!49 = !DILocation(line: 37, column: 21, scope: !28)
!50 = !DILocation(line: 37, column: 35, scope: !28)
!51 = !DILocation(line: 38, column: 21, scope: !28)
!52 = !DILocation(line: 38, column: 34, scope: !28)
!53 = !DILocation(line: 39, column: 21, scope: !28)
!54 = !DILocation(line: 39, column: 34, scope: !28)
!55 = !DILocation(line: 40, column: 1, scope: !28)
!56 = distinct !DISubprogram(name: "print_device_values", scope: !3, file: !3, line: 42, type: !29, scopeLine: 43, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!57 = !DILocation(line: 44, column: 43, scope: !56)
!58 = !DILocation(line: 44, column: 58, scope: !56)
!59 = !DILocation(line: 44, column: 3, scope: !56)
!60 = !DILocation(line: 45, column: 52, scope: !56)
!61 = !DILocation(line: 45, column: 34, scope: !56)
!62 = !DILocation(line: 45, column: 3, scope: !56)
!63 = !DILocation(line: 46, column: 51, scope: !56)
!64 = !DILocation(line: 46, column: 33, scope: !56)
!65 = !DILocation(line: 46, column: 3, scope: !56)
!66 = !DILocation(line: 47, column: 51, scope: !56)
!67 = !DILocation(line: 47, column: 33, scope: !56)
!68 = !DILocation(line: 47, column: 3, scope: !56)
!69 = !DILocation(line: 48, column: 1, scope: !56)
!70 = distinct !DISubprogram(name: "modify_device_wrapper", scope: !3, file: !3, line: 50, type: !71, scopeLine: 51, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!71 = !DISubroutineType(types: !72)
!72 = !{null, !9, !9}
!73 = !DILocalVariable(name: "new_a", arg: 1, scope: !70, file: !3, line: 50, type: !9)
!74 = !DILocation(line: 50, column: 32, scope: !70)
!75 = !DILocalVariable(name: "new_b", arg: 2, scope: !70, file: !3, line: 50, type: !9)
!76 = !DILocation(line: 50, column: 43, scope: !70)
!77 = !DILocation(line: 52, column: 19, scope: !70)
!78 = !DILocation(line: 52, column: 17, scope: !70)
!79 = !DILocation(line: 53, column: 19, scope: !70)
!80 = !DILocation(line: 53, column: 17, scope: !70)
!81 = !DILocation(line: 54, column: 1, scope: !70)
!82 = distinct !DISubprogram(name: "modify_device_registers", scope: !3, file: !3, line: 56, type: !83, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!83 = !DISubroutineType(types: !84)
!84 = !{null, !16, !9}
!85 = !DILocalVariable(name: "new_char_value", arg: 1, scope: !82, file: !3, line: 56, type: !16)
!86 = !DILocation(line: 56, column: 35, scope: !82)
!87 = !DILocalVariable(name: "new_int_value", arg: 2, scope: !82, file: !3, line: 56, type: !9)
!88 = !DILocation(line: 56, column: 55, scope: !82)
!89 = !DILocation(line: 58, column: 37, scope: !82)
!90 = !DILocation(line: 58, column: 21, scope: !82)
!91 = !DILocation(line: 58, column: 35, scope: !82)
!92 = !DILocation(line: 59, column: 36, scope: !82)
!93 = !DILocation(line: 59, column: 21, scope: !82)
!94 = !DILocation(line: 59, column: 34, scope: !82)
!95 = !DILocation(line: 60, column: 1, scope: !82)
!96 = distinct !DISubprogram(name: "free_device_resources", scope: !3, file: !3, line: 62, type: !29, scopeLine: 63, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!97 = !DILocation(line: 64, column: 25, scope: !96)
!98 = !DILocation(line: 64, column: 3, scope: !96)
!99 = !DILocation(line: 65, column: 25, scope: !96)
!100 = !DILocation(line: 65, column: 8, scope: !96)
!101 = !DILocation(line: 65, column: 3, scope: !96)
!102 = !DILocation(line: 66, column: 25, scope: !96)
!103 = !DILocation(line: 66, column: 8, scope: !96)
!104 = !DILocation(line: 66, column: 3, scope: !96)
!105 = !DILocation(line: 67, column: 1, scope: !96)
!106 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 69, type: !107, scopeLine: 70, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!107 = !DISubroutineType(types: !108)
!108 = !{!9}
!109 = !DILocation(line: 71, column: 3, scope: !106)
!110 = !DILocation(line: 73, column: 3, scope: !106)
!111 = !DILocation(line: 74, column: 3, scope: !106)
!112 = !DILocalVariable(name: "temp_value", scope: !106, file: !3, line: 76, type: !9)
!113 = !DILocation(line: 76, column: 7, scope: !106)
!114 = !DILocation(line: 77, column: 36, scope: !106)
!115 = !DILocation(line: 77, column: 21, scope: !106)
!116 = !DILocation(line: 77, column: 34, scope: !106)
!117 = !DILocation(line: 79, column: 3, scope: !106)
!118 = !DILocation(line: 80, column: 3, scope: !106)
!119 = !DILocation(line: 81, column: 3, scope: !106)
!120 = !DILocation(line: 83, column: 3, scope: !106)
!121 = !DILocation(line: 84, column: 3, scope: !106)
!122 = !DILocation(line: 85, column: 3, scope: !106)
!123 = !DILocation(line: 87, column: 3, scope: !106)
!124 = !DILocation(line: 89, column: 3, scope: !106)
!125 = !DILocation(line: 91, column: 3, scope: !106)
