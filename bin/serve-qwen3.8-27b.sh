#!/usr/bin/env bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>

here=$(cd "$(dirname "$0")/.." && pwd)
# echo $here

/opt/bin/ninfer-serve \
/opt/llm_models/Feyd89/Qwen3.8-27B-QUASAR-QAT-nvfp4-NInfer/qwen3_8_27b_quasar_nvfp4_dflash2.ninfer \
--profile 27b \
--model-id qwen3.8-27b \
--chat-template "${here}/github/capy-flash/tools/chat_templates/qwen3_8.jinja" \
--tp 2 \
--devices 0,1 \
--kv-dtype int8 \
--max-context 196608 \
--device-state-slots 4 \
--max-concurrency 1 \
--spec dflash2 \
--draft-tokens 7 \
--lm-head-draft \
--host-state-slots 8 \
--host-kv-mib 4096 \
--prefill-chunk 2048 \
--vision \
--vision-device 0 \
--max-vision-tokens 4096 \
--host 0.0.0.0 \
--port 8080
