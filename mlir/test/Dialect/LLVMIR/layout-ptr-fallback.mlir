// RUN: mlir-opt %s -split-input-file -verify-diagnostics

module attributes {
  dlti.dl_spec = #dlti.dl_spec<!llvm.ptr = dense<32> : vector<3xi64>>
} {
  module attributes {
    dlti.dl_spec = #dlti.dl_spec<!llvm.ptr<5> = dense<32> : vector<3xi64>>
  } {}
}

// -----

module attributes {
  dlti.dl_spec = #dlti.dl_spec<!llvm.ptr = dense<32> : vector<3xi64>, !llvm.ptr<5> = dense<64> : vector<3xi64>>
} {
  module attributes {
    dlti.dl_spec = #dlti.dl_spec<!llvm.ptr<5> = dense<64> : vector<3xi64>>
  } {}
}

// -----

// expected-note@below {{enclosing op with data layout}}
module attributes {
  dlti.dl_spec = #dlti.dl_spec<!llvm.ptr = dense<32> : vector<3xi64>>
} {
  // expected-error@below {{data layout does not combine with layouts of enclosing ops}}
  module attributes {
    dlti.dl_spec = #dlti.dl_spec<!llvm.ptr<5> = dense<64> : vector<3xi64>>
  } {}
}
