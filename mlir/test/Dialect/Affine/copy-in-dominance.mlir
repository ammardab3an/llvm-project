// RUN: mlir-opt %s -affine-data-copy-generate | FileCheck %s
// RUN: mlir-opt %s -affine-data-copy-generate=generate-dma | FileCheck %s --check-prefix=DMA

// DMA-LABEL: func.func @f(
// DMA: %[[SRC:.*]] = memref.get_global @g2
// DMA: %[[BUF:.*]] = memref.alloc() : memref<1xi64, 1>
// DMA: affine.dma_start %[[SRC]][{{.*}}], %[[BUF]][
// DMA: affine.load %[[BUF]]
// CHECK-LABEL: func.func @f(
// CHECK: %[[SRC:.*]] = memref.get_global @g2
// CHECK: %[[BUF:.*]] = memref.alloc()
// CHECK: %[[VAL:.*]] = affine.load %[[SRC]]
// CHECK: affine.store %[[VAL]], %[[BUF]]
// CHECK: affine.load %[[BUF]]
memref.global "private" constant @g1 : memref<8xi64> = dense<[0, 1, 2, 3, 4, 5, 6, 7]>
memref.global "private" constant @g2 : memref<8xi64> = dense<[7, 6, 5, 4, 3, 2, 1, 0]>

func.func @f(%s: index, %t: index) -> i64 {
  %a = memref.get_global @g1 : memref<8xi64>
  %x = affine.load %a[symbol(%s)] : memref<8xi64>
  %b = memref.get_global @g2 : memref<8xi64>
  %y = affine.load %b[symbol(%t)] : memref<8xi64>
  %r = arith.addi %x, %y : i64
  return %r : i64
}

// DMA-LABEL: func.func @mixed(
// DMA: %[[SRC:.*]] = memref.get_global @writable
// DMA: %[[BUF:.*]] = memref.alloc() : memref<1xi64, 1>
// DMA: affine.dma_start %[[SRC]][{{.*}}], %[[BUF]][
// DMA: affine.store %{{.*}}, %[[BUF]]
// DMA: affine.dma_start %[[BUF]][{{.*}}], %[[SRC]][
// CHECK-LABEL: func.func @mixed(
// CHECK: %[[SRC:.*]] = memref.get_global @writable
// CHECK: %[[BUF:.*]] = memref.alloc()
// CHECK: affine.load %[[SRC]]
// CHECK: affine.store %{{.*}}, %[[BUF]]
// CHECK: affine.load %[[BUF]]
// CHECK: affine.store %{{.*}}, %[[SRC]]
memref.global "private" @writable : memref<8xi64>

func.func @mixed(%s: index, %t: index) {
  %a = memref.get_global @g1 : memref<8xi64>
  %x = affine.load %a[symbol(%s)] : memref<8xi64>
  %b = memref.get_global @writable : memref<8xi64>
  %y = affine.load %b[symbol(%t)] : memref<8xi64>
  %r = arith.addi %x, %y : i64
  affine.store %r, %b[symbol(%t)] : memref<8xi64>
  return
}
