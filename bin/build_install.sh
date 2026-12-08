#!/bin/bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>


# Strict mode: exit on error, unset variable, or pipeline failure
set -euo pipefail


# Directory of this script.
SCRIPT_DIR="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

# Repository root.
REPO_DIR="$(dirname "$SCRIPT_DIR")"

# Cloned capy-flash repository.
LLAMA_DIR="${REPO_DIR}/github/capy-flash"

# Installation directory.
INSTALL_DIR=/opt/capy-flash

# Directory for symbolic links to installed binaries.
BIN_DIR=/opt/bin

# Binaries to build and install.
FILE_LIST="ninfer-serve ninfer ninfer-perplexity"

# echo ${REPO_DIR}
# echo ${LLAMA_DIR}

# ----------------------------------------
# Checkout
# ----------------------------------------

# Source the CUDA environment.
# source "${REPO_DIR}/../../nvidia/ed_nvidia_cuda/bin/setenv_fedora_cuda_12.9.sh"
source "${REPO_DIR}/../../nvidia/ed_nvidia_cuda/bin/setenv_fedora_cuda_13.1.sh"

# Clone github repo if it does not exist.
if [ ! -d "$LLAMA_DIR" ]; then
    mkdir -p "$(dirname "$LLAMA_DIR")"
    git clone https://github.com/ValerioDolci/capy-flash.git "$LLAMA_DIR"
fi

# Enter github repo.
cd "$LLAMA_DIR"

# Fetch the latest tags from github.
git fetch --tags --force

# Check out the latest release tag (capy-flash tags releases as bNNNN
# LATEST_TAG="$(git for-each-ref --sort=-v:refname --count=1 --format='%(refname:short)' 'refs/tags/b*')"
LATEST_TAG="$(git for-each-ref --sort=-v:refname --count=1 --format='%(refname:short)' 'refs/tags/v*')"
# echo $LATEST_TAG
git checkout "$LATEST_TAG"

# ----------------------------------------
# Build
# ----------------------------------------

# Clean old build directory.
if [ -d "build" ]; then
    rm -rf build/*
fi

# Configure.
cmake -S . -B build -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CUDA_ARCHITECTURES=120a \
    -DBUILD_SHARED_LIBS=OFF \
    -DNINFER_BUILD_APPS=ON \
    -DNINFER_BUILD_BENCHMARKS=OFF \
    -DBUILD_TESTING=OFF

# Build.
ninja -C build -j "$(nproc)" $(printf 'apps/%s ' $FILE_LIST)

# ----------------------------------------
# Install
# ----------------------------------------

# Create installation directories
CURRENT_USER="$(whoami)"

if [ ! -d "$INSTALL_DIR" ]; then
    sudo mkdir -p "$INSTALL_DIR"
    sudo chown "${CURRENT_USER}:${CURRENT_USER}" "$INSTALL_DIR"
    mkdir -p "$INSTALL_DIR/bin"
fi

# Copy files and create symbolic links.
for target in $FILE_LIST; do
    cp "${LLAMA_DIR}/build/apps/$target" "$INSTALL_DIR/bin/"
    ln -sf "$INSTALL_DIR/bin/$target" "$BIN_DIR/$target"
done


# ----------------------------------------
# Summary
# ----------------------------------------
echo "capy-flash ${LATEST_TAG} installed:"
for target in $FILE_LIST; do
    echo "  ${INSTALL_DIR}/bin/$target"
    echo "  ${BIN_DIR}/$target -> ${INSTALL_DIR}/bin/$target"
done
