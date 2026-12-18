//--------------------------------------------------------------------------------------------------
// WHEN CREATING A NEW TEST, PLEASE JUST COPY & PASTE WITHOUT EDITS.
//
// Set-up that's shared across all tests in this directory. In principle, this
// config could be moved to lit.local.cfg. However, there are downstream users that
//  do not use these LIT config files. Hence why this is kept inline.
//
// DEFINE: %{sparsifier_opts} = enable-runtime-library=true
// DEFINE: %{sparsifier_opts_sve} = enable-arm-sve=true %{sparsifier_opts}
// DEFINE: %{compile} = mlir-opt %s --sparsifier="%{sparsifier_opts}"
// DEFINE: %{compile_sve} = mlir-opt %s --sparsifier="%{sparsifier_opts_sve}"
// DEFINE: %{run_libs} = -shared-libs=%mlir_c_runner_utils,%mlir_runner_utils
// DEFINE: %{run_libs_sve} = -shared-libs=%native_mlir_runner_utils,%native_mlir_c_runner_utils
// DEFINE: %{run_opts} = -e main -entry-point-result=void
// DEFINE: %{run} = mlir-runner %{run_opts} %{run_libs}
// DEFINE: %{run_sve} = %mcr_aarch64_cmd --march=aarch64 --mattr="+sve" %{run_opts} %{run_libs_sve}
//
// DEFINE: %{env} =
//--------------------------------------------------------------------------------------------------

// RUN: %{compile} | %{run} | FileCheck %s
// REDEFINE: %{sparsifier_opts} = enable-runtime-library=false
// RUN: %{compile} | %{run} | FileCheck %s

// Check left-only, right-only, overlapping and absent coordinates.
// CHECK: ( -4, -3, 0, 0, -2, 0 )
// CHECK-NEXT: ( 0, 0, 5, 2, 8, 0 )
// CHECK-NEXT: ( 0, 0, 0, 0, 8, 0 )
// CHECK-NEXT: ( -4, -3, 5, 2, -2, 0 )
// CHECK-NEXT: ( -4, -3, 0, 0, {{[nN][aA][nN]}}, 0 )
// CHECK-NEXT: ( 0, 0, 5, 2, {{[nN][aA][nN]}}, 0 )

#id = affine_map<(i) -> (i)>
#s = #sparse_tensor.encoding<{ map = (i) -> (i : compressed) }>

func.func @main() {
  %z = arith.constant 0 : index
  %zeroi32 = arith.constant 0 : i32
  %ai32 = arith.constant dense<[-4, 0, 5, 0, 8, 0]> : tensor<6xi32>
  %bi32 = arith.constant dense<[0, -3, 0, 2, -2, 0]> : tensor<6xi32>
  %xi32 = sparse_tensor.convert %ai32 : tensor<6xi32> to tensor<6xi32, #s>
  %yi32 = sparse_tensor.convert %bi32 : tensor<6xi32> to tensor<6xi32, #s>
  %initi32 = arith.constant dense<0> : tensor<6xi32>
  %minsi = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xi32, %yi32 : tensor<6xi32, #s>, tensor<6xi32, #s>) outs(%initi32 : tensor<6xi32>) {
    ^bb0(%lhs: i32, %rhs: i32, %out: i32):
      %r = arith.minsi %lhs, %rhs : i32
      linalg.yield %r : i32
  } -> tensor<6xi32>
  %vminsi = vector.transfer_read %minsi[%z], %zeroi32 : tensor<6xi32>, vector<6xi32>
  vector.print %vminsi : vector<6xi32>
  %maxsi = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xi32, %yi32 : tensor<6xi32, #s>, tensor<6xi32, #s>) outs(%initi32 : tensor<6xi32>) {
    ^bb0(%lhs: i32, %rhs: i32, %out: i32):
      %r = arith.maxsi %lhs, %rhs : i32
      linalg.yield %r : i32
  } -> tensor<6xi32>
  %vmaxsi = vector.transfer_read %maxsi[%z], %zeroi32 : tensor<6xi32>, vector<6xi32>
  vector.print %vmaxsi : vector<6xi32>
  %minui = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xi32, %yi32 : tensor<6xi32, #s>, tensor<6xi32, #s>) outs(%initi32 : tensor<6xi32>) {
    ^bb0(%lhs: i32, %rhs: i32, %out: i32):
      %r = arith.minui %lhs, %rhs : i32
      linalg.yield %r : i32
  } -> tensor<6xi32>
  %vminui = vector.transfer_read %minui[%z], %zeroi32 : tensor<6xi32>, vector<6xi32>
  vector.print %vminui : vector<6xi32>
  %maxui = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xi32, %yi32 : tensor<6xi32, #s>, tensor<6xi32, #s>) outs(%initi32 : tensor<6xi32>) {
    ^bb0(%lhs: i32, %rhs: i32, %out: i32):
      %r = arith.maxui %lhs, %rhs : i32
      linalg.yield %r : i32
  } -> tensor<6xi32>
  %vmaxui = vector.transfer_read %maxui[%z], %zeroi32 : tensor<6xi32>, vector<6xi32>
  vector.print %vmaxui : vector<6xi32>
  bufferization.dealloc_tensor %xi32 : tensor<6xi32, #s>
  bufferization.dealloc_tensor %yi32 : tensor<6xi32, #s>
  %zerof32 = arith.constant 0.0 : f32
  %af32 = arith.constant dense<[-4.0, 0.0, 5.0, 0.0, 8.0, 0.0]> : tensor<6xf32>
  %bf32 = arith.constant dense<[0.0, -3.0, 0.0, 2.0, 0x7FC00000, 0.0]> : tensor<6xf32>
  %xf32 = sparse_tensor.convert %af32 : tensor<6xf32> to tensor<6xf32, #s>
  %yf32 = sparse_tensor.convert %bf32 : tensor<6xf32> to tensor<6xf32, #s>
  %initf32 = arith.constant dense<0.0> : tensor<6xf32>
  %minimumf = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xf32, %yf32 : tensor<6xf32, #s>, tensor<6xf32, #s>) outs(%initf32 : tensor<6xf32>) {
    ^bb0(%lhs: f32, %rhs: f32, %out: f32):
      %r = arith.minimumf %lhs, %rhs : f32
      linalg.yield %r : f32
  } -> tensor<6xf32>
  %vminimumf = vector.transfer_read %minimumf[%z], %zerof32 : tensor<6xf32>, vector<6xf32>
  vector.print %vminimumf : vector<6xf32>
  %maximumf = linalg.generic {
      indexing_maps = [#id, #id, #id], iterator_types = ["parallel"]
    } ins(%xf32, %yf32 : tensor<6xf32, #s>, tensor<6xf32, #s>) outs(%initf32 : tensor<6xf32>) {
    ^bb0(%lhs: f32, %rhs: f32, %out: f32):
      %r = arith.maximumf %lhs, %rhs : f32
      linalg.yield %r : f32
  } -> tensor<6xf32>
  %vmaximumf = vector.transfer_read %maximumf[%z], %zerof32 : tensor<6xf32>, vector<6xf32>
  vector.print %vmaximumf : vector<6xf32>
  bufferization.dealloc_tensor %xf32 : tensor<6xf32, #s>
  bufferization.dealloc_tensor %yf32 : tensor<6xf32, #s>
  return
}
