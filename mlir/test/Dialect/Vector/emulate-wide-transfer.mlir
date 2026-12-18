// RUN: mlir-opt %s -test-emulate-narrow-int="arith-compute-bitwidth=1 memref-load-bitwidth=32" -split-input-file -verify-diagnostics | FileCheck %s

// CHECK-LABEL: func.func @half
// CHECK: %[[READ:.*]] = vector.transfer_read {{.*}} : memref<8xi32>, vector<5xi32>
// CHECK: vector.bitcast %[[READ]] : vector<5xi32> to vector<10xf16>
// CHECK: vector.extract {{.*}} : f16 from vector<10xf16>
func.func @half(%i: index) -> vector<8xf16> {
  %m = memref.alloc() : memref<16xf16>
  %pad = arith.constant 0.0 : f16
  %v = vector.transfer_read %m[%i], %pad : memref<16xf16>, vector<8xf16>
  return %v : vector<8xf16>
}

// -----

// CHECK-LABEL: func.func @byte
// CHECK: %[[READ:.*]] = vector.transfer_read {{.*}} : memref<4xi32>, vector<3xi32>
// CHECK: vector.bitcast %[[READ]] : vector<3xi32> to vector<12xi8>
// CHECK: vector.extract {{.*}} : i8 from vector<12xi8>
func.func @byte(%i: index) -> vector<8xi8> {
  %m = memref.alloc() : memref<16xi8>
  %pad = arith.constant 0 : i8
  %v = vector.transfer_read %m[%i], %pad : memref<16xi8>, vector<8xi8>
  return %v : vector<8xi8>
}

// -----

func.func @unsupported(%m: memref<4x?x16xf16>, %i: index) {
  %pad = arith.constant 0.0 : f16
  // expected-error @+1 {{failed to legalize operation 'vector.transfer_read'}}
  %v = vector.transfer_read %m[%i, %i, %i], %pad : memref<4x?x16xf16>, vector<8xf16>
  return
}

// -----

// CHECK-LABEL: func.func @odd_start
// CHECK: %[[SCALE:.*]] = arith.constant 65537 : i32
// CHECK: %[[PAD:.*]] = arith.muli {{.*}}, %[[SCALE]] : i32
// CHECK: vector.transfer_read {{.*}}, %[[PAD]] : memref<8xi32>, vector<5xi32>
// CHECK: %[[WIDE:.*]] = vector.bitcast {{.*}} to vector<10xf16>
// CHECK: vector.extract_strided_slice %[[WIDE]] offsets = [1], sizes = [8]
func.func @odd_start() -> vector<8xf16> {
  %m = memref.alloc() : memref<16xf16>
  %i = arith.constant 13 : index
  %pad = arith.constant 3.0 : f16
  %v = vector.transfer_read %m[%i], %pad : memref<16xf16>, vector<8xf16>
  return %v : vector<8xf16>
}
