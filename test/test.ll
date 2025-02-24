; ModuleID = 'test.c'
source_filename = "test.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.alias = type { i32* }

@alias = common dso_local global %struct.alias zeroinitializer, align 8, !dbg !0
@.str = private unnamed_addr constant [11 x i8] c"test %d %d\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !15 {
entry:
  %retval = alloca i32, align 4
  %tmp = alloca i32, align 4
  %alias_test_a = alloca i32*, align 8
  %alias_test_b = alloca i32*, align 8
  store i32 0, i32* %retval, align 4
  %call = call noalias i8* @malloc(i64 4) #4, !dbg !18
  %0 = bitcast i8* %call to i32*, !dbg !18
  store i32* %0, i32** getelementptr inbounds (%struct.alias, %struct.alias* @alias, i32 0, i32 0), align 8, !dbg !19
  %1 = load i32*, i32** getelementptr inbounds (%struct.alias, %struct.alias* @alias, i32 0, i32 0), align 8, !dbg !20
  store i32 1, i32* %1, align 4, !dbg !21
  call void @llvm.dbg.declare(metadata i32* %tmp, metadata !22, metadata !DIExpression()), !dbg !23
  store i32 9, i32* %tmp, align 4, !dbg !23
  store i32* %tmp, i32** getelementptr inbounds (%struct.alias, %struct.alias* @alias, i32 0, i32 0), align 8, !dbg !24
  call void @llvm.dbg.declare(metadata i32** %alias_test_a, metadata !25, metadata !DIExpression()), !dbg !26
  %call1 = call noalias i8* @malloc(i64 4) #4, !dbg !27
  %2 = bitcast i8* %call1 to i32*, !dbg !27
  store i32* %2, i32** %alias_test_a, align 8, !dbg !26
  call void @llvm.dbg.declare(metadata i32** %alias_test_b, metadata !28, metadata !DIExpression()), !dbg !29
  %call2 = call noalias i8* @malloc(i64 4) #4, !dbg !30
  %3 = bitcast i8* %call2 to i32*, !dbg !30
  store i32* %3, i32** %alias_test_b, align 8, !dbg !29
  %4 = load i32*, i32** %alias_test_a, align 8, !dbg !31
  store i32 9, i32* %4, align 4, !dbg !32
  %5 = load i32*, i32** %alias_test_b, align 8, !dbg !33
  store i32 19, i32* %5, align 4, !dbg !34
  %6 = load i32*, i32** %alias_test_a, align 8, !dbg !35
  store i32* %6, i32** getelementptr inbounds (%struct.alias, %struct.alias* @alias, i32 0, i32 0), align 8, !dbg !36
  %7 = load i32*, i32** %alias_test_a, align 8, !dbg !37
  store i32* %7, i32** %alias_test_b, align 8, !dbg !38
  %8 = load i32*, i32** %alias_test_a, align 8, !dbg !39
  %9 = load i32, i32* %8, align 4, !dbg !40
  %10 = load i32*, i32** %alias_test_b, align 8, !dbg !41
  %11 = load i32, i32* %10, align 4, !dbg !42
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([11 x i8], [11 x i8]* @.str, i64 0, i64 0), i32 %9, i32 %11), !dbg !43
  ret i32 0, !dbg !44
}

; Function Attrs: nounwind
declare dso_local noalias i8* @malloc(i64) #1

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #2

declare dso_local i32 @printf(i8*, ...) #3

attributes #0 = { noinline nounwind optnone uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #2 = { nounwind readnone speculatable willreturn }
attributes #3 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "alias", scope: !2, file: !3, line: 7, type: !6, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 ", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "test.c", directory: "/home/swb/drvana/test")
!4 = !{}
!5 = !{!0}
!6 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alias", file: !3, line: 4, size: 64, elements: !7)
!7 = !{!8}
!8 = !DIDerivedType(tag: DW_TAG_member, name: "alias_test", scope: !6, file: !3, line: 6, baseType: !9, size: 64)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 "}
!15 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 9, type: !16, scopeLine: 10, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!10}
!18 = !DILocation(line: 11, column: 22, scope: !15)
!19 = !DILocation(line: 11, column: 20, scope: !15)
!20 = !DILocation(line: 12, column: 10, scope: !15)
!21 = !DILocation(line: 12, column: 21, scope: !15)
!22 = !DILocalVariable(name: "tmp", scope: !15, file: !3, line: 14, type: !10)
!23 = !DILocation(line: 14, column: 7, scope: !15)
!24 = !DILocation(line: 15, column: 20, scope: !15)
!25 = !DILocalVariable(name: "alias_test_a", scope: !15, file: !3, line: 17, type: !9)
!26 = !DILocation(line: 17, column: 8, scope: !15)
!27 = !DILocation(line: 17, column: 23, scope: !15)
!28 = !DILocalVariable(name: "alias_test_b", scope: !15, file: !3, line: 18, type: !9)
!29 = !DILocation(line: 18, column: 8, scope: !15)
!30 = !DILocation(line: 18, column: 23, scope: !15)
!31 = !DILocation(line: 20, column: 4, scope: !15)
!32 = !DILocation(line: 20, column: 17, scope: !15)
!33 = !DILocation(line: 21, column: 4, scope: !15)
!34 = !DILocation(line: 21, column: 17, scope: !15)
!35 = !DILocation(line: 23, column: 22, scope: !15)
!36 = !DILocation(line: 23, column: 20, scope: !15)
!37 = !DILocation(line: 24, column: 18, scope: !15)
!38 = !DILocation(line: 24, column: 16, scope: !15)
!39 = !DILocation(line: 26, column: 25, scope: !15)
!40 = !DILocation(line: 26, column: 24, scope: !15)
!41 = !DILocation(line: 26, column: 40, scope: !15)
!42 = !DILocation(line: 26, column: 39, scope: !15)
!43 = !DILocation(line: 26, column: 3, scope: !15)
!44 = !DILocation(line: 28, column: 3, scope: !15)
