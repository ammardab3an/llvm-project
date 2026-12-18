// RUN: mlir-opt %s -allow-unregistered-dialect -inline | FileCheck %s

// CHECK-LABEL: func.func private @keep()
// CHECK-LABEL: func.func @caller()
// CHECK: constant @keep
func.func private @keep() {
  return
}

func.func @caller() -> (() -> ()) {
  "unknown.scope"() ({}) : () -> ()
  %f = func.constant @keep : () -> ()
  return %f : () -> ()
}
