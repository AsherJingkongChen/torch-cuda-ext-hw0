#! /usr/bin/env bash

set -xeuo pipefail

source /etc/os-release
curl -fsSL -o /tmp/cuda-keyring.deb "https://developer.download.nvidia.com/compute/cuda/repos/ubuntu${VERSION_ID/./}/$(arch)/cuda-keyring_1.1-1_all.deb"
sudo dpkg -i /tmp/cuda-keyring.deb
sudo apt-get update
sudo apt-get install -y build-essential cmake git curl cuda-toolkit ninja-build
command -v uv > /dev/null 2>&1 || (curl -LsSf https://astral.sh/uv/install.sh | sh)

sudo tee /etc/profile.d/cuda.sh > /dev/null <<'EOF'
export PATH=/usr/local/cuda/bin:$PATH
export LD_LIBRARY_PATH=/usr/local/cuda/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}
EOF
sudo chmod 644 /etc/profile.d/cuda.sh
