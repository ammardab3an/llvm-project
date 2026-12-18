// RUN: mlir-opt %s -test-emulate-narrow-int -split-input-file -verify-diagnostics

func.func @load() {
  %m = memref.alloca() : memref<vector<[2]x2xi1>>
  // expected-error @+1 {{failed to legalize operation 'memref.load'}}
  %v = memref.load %m[] : memref<vector<[2]x2xi1>>
  return
}

// -----

func.func @store(%v: vector<4xi1>) {
  %m = memref.alloca() : memref<vector<4xi1>>
  // expected-error @+1 {{failed to legalize operation 'memref.store'}}
  memref.store %v, %m[] : memref<vector<4xi1>>
  return
}
