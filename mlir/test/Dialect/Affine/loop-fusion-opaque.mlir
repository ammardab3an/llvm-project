// RUN: mlir-opt %s -pass-pipeline='builtin.module(func.func(affine-loop-fusion{mode=producer maximal}))' | FileCheck %s

// The call may modify any element, including ones from prior iterations.
// CHECK-LABEL: func.func @control
// CHECK: affine.for
// CHECK: affine.store
// CHECK: call @opaque
// CHECK: affine.for
// CHECK: affine.load
module {
  func.func private @opaque(memref<?xf64>)
  func.func @control(%in: memref<32xf64>, %comm: memref<32xf64>, %out: memref<32xf64>) {
    affine.for %i = 0 to 16 {
      %a = affine.load %in[%i] : memref<32xf64>
      %b = arith.addf %a, %a : f64
      affine.store %b, %comm[%i] : memref<32xf64>
      %alias = memref.cast %comm : memref<32xf64> to memref<?xf64>
      func.call @opaque(%alias) : (memref<?xf64>) -> ()
    }
    affine.for %j = 0 to 16 {
      %c = affine.load %comm[%j] : memref<32xf64>
      %d = arith.addf %c, %c : f64
      affine.store %d, %out[%j] : memref<32xf64>
    }
    return
  }

  // A non-affine write to a fixed index can affect earlier iterations.
  // CHECK-LABEL: func.func @fixed_index
  // CHECK: affine.for
  // CHECK: memref.store
  // CHECK: affine.for
  // CHECK: affine.load
  func.func @fixed_index(%in: memref<32xf64>, %comm: memref<32xf64>, %out: memref<32xf64>) {
    affine.for %i = 0 to 16 {
      %a = affine.load %in[%i] : memref<32xf64>
      %b = arith.addf %a, %a : f64
      affine.store %b, %comm[%i] : memref<32xf64>
      %z = arith.constant 0 : index
      memref.store %a, %comm[%z] : memref<32xf64>
    }
    affine.for %j = 0 to 16 {
      %c = affine.load %comm[%j] : memref<32xf64>
      %d = arith.addf %c, %c : f64
      affine.store %d, %out[%j] : memref<32xf64>
    }
    return
  }

  // The read through the cast must observe the completed producer.
  // CHECK-LABEL: func.func @read_alias
  // CHECK: affine.for
  // CHECK: affine.store
  // CHECK: affine.for
  // CHECK: memref.load
  func.func @read_alias(%in: memref<32xf64>, %out: memref<32xf64>) {
    %buf = memref.alloc() : memref<32xf64>
    %view = memref.cast %buf : memref<32xf64> to memref<?xf64>
    %last = arith.constant 31 : index
    affine.for %i = 0 to 32 {
      %v = affine.load %in[%i] : memref<32xf64>
      affine.store %v, %buf[%i] : memref<32xf64>
    }
    affine.for %i = 0 to 32 {
      %x = affine.load %buf[%i] : memref<32xf64>
      %y = memref.load %view[%last] : memref<?xf64>
      %sum = arith.addf %x, %y : f64
      affine.store %sum, %out[%i] : memref<32xf64>
    }
    return
  }
}
