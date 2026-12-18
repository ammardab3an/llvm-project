// RUN: mlir-opt %s -one-shot-bufferize=bufferize-function-boundaries -split-input-file -verify-diagnostics
// RUN: mlir-opt %s -test-one-shot-module-bufferize -split-input-file -verify-diagnostics

// expected-error @+2 {{invalid memref element type '!llvm.array<1 x i32>'}}
// expected-error @+1 {{failed to bufferize op}}
func.func private @result(tensor<f64>) -> tensor<!llvm.array<1 x i32>>

// -----

// expected-error @+2 {{invalid memref element type '!llvm.array<1 x i32>'}}
// expected-error @+1 {{failed to bufferize op}}
func.func private @argument(tensor<!llvm.array<1 x i32>>)
