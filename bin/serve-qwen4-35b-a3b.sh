#!/usr/bin/env bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>

/opt/bin/ninfer-serve \
/opt/llm_models/Feyd89/Qwen4-35B-A3B-NVFP4-capy-flash/qwen4_35b_a3b_nvfp4_a16_vision.ninfer \
--profile 35b-a3b \
--model-id qwen4-35b-a3b \
--devices 0,1 \
--experts resident \
--max-concurrency 1 \
--host-kv-mib 4096 \
--spec mtp \
--max-context 262144 \
--draft-tokens 3 \
--vision \
--vision-device 0 \
--max-vision-tokens 4096 \
--host 0.0.0.0 \
--port 8080
