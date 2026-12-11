#!/bin/bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>


# Strict mode: exit on error, unset variable, or pipeline failure
set -euo pipefail


# One repo id per download; local dir is derived as its basename under /opt/llm_models/jesdga/
DIR_LIST=(
    "Feyd89/Qwen4-35B-A3B-NVFP4-capy-flash"
    "Feyd89/Qwen3.8-27B-QUASAR-QAT-nvfp4-NInfer"
)

# One file per download, parallel to DIR_LIST
NAME_LIST=(
    "qwen4_35b_a3b_nvfp4_a16_vision.ninfer"
    "qwen3_8_27b_quasar_nvfp4_dflash2.ninfer"
)

for i in "${!DIR_LIST[@]}"; do
    hf download "${DIR_LIST[$i]}" "${NAME_LIST[$i]}" --local-dir "/opt/llm_models/${DIR_LIST[$i]}"
done
