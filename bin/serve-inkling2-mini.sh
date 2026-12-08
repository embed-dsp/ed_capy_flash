#!/usr/bin/env bash

# Copyright (c) 2026 embed-dsp, All Rights Reserved.
# Author: Gudmundur Bogason <gb@embed-dsp.com>

/opt/bin/ninfer-serve \
/opt/llm_models/Feyd89/Inkling-2-Mini-NVFP4-capy-flash/capy-flash-inkling2-mini-nvfp4.ninfer \
--model-id inkling-2-mini \
--tp 2 \
--devices 0,1 \
--spec auto \
--draft-tokens 3 \
--max-context 165888 \
--prefill-chunk 4096 \
--embedding-host \
--host 0.0.0.0 \
--port 8080
