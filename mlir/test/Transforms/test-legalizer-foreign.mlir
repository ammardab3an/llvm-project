// RUN: mlir-opt %s -test-legalize-patterns="allow-pattern-rollback=0" | FileCheck %s

// CHECK-LABEL: spirv.func @foreign
// CHECK: spirv.ReturnValue
spirv.func @foreign(%a: i32) -> i32 "None" {
  spirv.ReturnValue %a : i32
}
