// RUN: mlir-opt %s -test-legalize-patterns="allow-pattern-rollback=0" | FileCheck %s

// CHECK-LABEL: func.func @fold
// CHECK: %[[SUM:.*]] = tosa.const values(dense<4.000000e+00>
// CHECK-NOT: tosa.add
// CHECK: return %[[SUM]] : tensor<1xf32>
func.func @fold() -> tensor<1xf32> {
  %c = tosa.const values(dense<2.0> : tensor<1xf32>) : () -> tensor<1xf32>
  %r = tosa.add %c, %c : (tensor<1xf32>, tensor<1xf32>) -> tensor<1xf32>
  return %r : tensor<1xf32>
}
