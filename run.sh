#! /usr/bin/env bash

set -xeuo pipefail

rm -rf test
uv init test
cd test
uv add torch numpy
tee main.py > /dev/null <<'PY'
from torch.utils.cpp_extension import load_inline
src=r'''
#include <torch/extension.h>
#include <cuda_runtime.h>
__global__ void k(){}
void touch(){ k<<<1,1>>>(); }
PYBIND11_MODULE(TORCH_EXTENSION_NAME,m){ m.def("touch",&touch); }
'''
print(load_inline("kext",[],cuda_sources=[src]).touch())
PY
uv run main.py
