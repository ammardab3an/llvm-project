// RUN: mlir-opt %s -test-ir-visitors | FileCheck %s

// CHECK: Block post-order erasures (no skip)
// CHECK-NEXT: Erasing block ^bb0 from region 0 from operation 'func.func'
// CHECK-NEXT: Erasing block ^bb0 from region 0 from operation 'memref.alloca_scope'
func.func @nested_user(%arg: i32) {
  %c = arith.constant 1 : i32
  cf.br ^next
^next:
  %result = memref.alloca_scope -> (i32) {
    %sum = arith.addi %arg, %c : i32
    memref.alloca_scope.return %sum : i32
  }
  return
}
