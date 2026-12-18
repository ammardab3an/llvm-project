// RUN: mlir-opt %s -affine-super-vectorize="virtual-vector-size=32,256" | FileCheck %s

// An incomplete mapping of the loop nest cannot describe a 2-D transfer.
// CHECK-LABEL: func.func @m(
// CHECK-NOT: vector.transfer
// CHECK: affine.load
// CHECK: affine.store
module {
  func.func @m() {
    %alloc = memref.alloc() : memref<1x8x8x64xf32>
    %alloc_0 = memref.alloc() : memref<1x18x18x64xf32>
    affine.for %arg0 = 0 to 1 {
      affine.for %arg1 = 0 to 8 {
        affine.for %arg2 = 0 to 64 {
          affine.for %arg3 = 0 to 1 {
            %0 = affine.load %alloc[%arg0, %arg0, %arg1, %arg2] : memref<1x8x8x64xf32>
            %1 = affine.load %alloc_0[%arg0, %arg0 * 2, %arg1 * 2, %arg2] : memref<1x18x18x64xf32>
            %2 = arith.cmpf ogt, %0, %1 : f32
            %3 = arith.select %2, %0, %1 : f32
            affine.store %3, %alloc[%arg0, %arg0, %arg1, %arg2] : memref<1x8x8x64xf32>
          }
        }
      }
    }
    return
  }
}
