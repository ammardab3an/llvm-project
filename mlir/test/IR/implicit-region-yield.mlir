// RUN: mlir-opt %s -split-input-file -verify-diagnostics

func.func @missing_type() {
  %0 = test.cse_of_single_block_op inputs() {
  } // expected-error {{expected ':'}}
}

// -----

func.func @missing_value(%x: i32) {
  // expected-error @+1 {{'test.region_yield' op requires a single operand}}
  %0 = test.cse_of_single_block_op inputs(%x) {
  } : i32 -> i32
  return
}
