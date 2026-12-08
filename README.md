
# Build and Installation of capy-flash

This repository contains bash scripts for the build and installation of the
[capy-flash](https://github.com/ValerioDolci/capy-flash) LLM inference engine on **Linux**.


## Overview

The `bin` directory contains the following bash scripts:

```text
bin/
├── build_install.sh        # Builder: clones/updates github/capy-flash/, builds from source
│                           # and installs into /opt/capy-flash/bin/ (symlinked from /opt/bin/).
├── download_models.sh      # Downloader: fetches the Qwen4-35B-A3B artifact with `hf download`.
├── serve-inkling2-mini.sh  # Launcher: runs /opt/bin/ninfer-serve for inkling-2-mini.
├── serve-qwen3.8-27b.sh    # Launcher: runs /opt/bin/ninfer-serve for qwen3.8-27b.
└── serve-qwen4-35b-a3b.sh  # Launcher: runs /opt/bin/ninfer-serve for qwen4-35b-a3b.
```

The installed tree after `build_install.sh`:

```text
/opt/capy-flash/bin/
├── ninfer-serve        # Serving binary
├── ninfer              # Inference CLI
└── ninfer-perplexity   # Perplexity CLI
```

```text
/opt/bin/
├── ninfer-serve    -> /opt/capy-flash/bin/ninfer-serve
├── ninfer          -> /opt/capy-flash/bin/ninfer
└── ninfer-perplexity -> /opt/capy-flash/bin/ninfer-perplexity
```


## Local Installation

Type the following command in the repository root. It clones or updates `github/capy-flash/`,
checks out the newest upstream `v*` tag, builds, and installs:

```sh
# Command
./bin/build_install.sh
```

Note: the script wipes `github/capy-flash/build/*` and moves the checkout to the newest tag.


## Serving

```sh
# Command (the script uses an absolute path to the binary; works from any directory)
./bin/serve-qwen4-35b-a3b.sh
./bin/serve-qwen3.8-27b.sh
./bin/serve-inkling2-mini.sh
```


## Links

* https://valeriodolci.github.io/capy-flash

GitHub
* https://github.com/ValerioDolci/capy-flash

Huggingface
* https://huggingface.co/Feyd89/Qwen4-35B-A3B-NVFP4-capy-flash
* https://huggingface.co/Feyd89/Qwen3.8-27B-QUASAR-QAT-nvfp4-NInfer
* https://huggingface.co/Feyd89/Inkling-2-Mini-NVFP4-capy-flash
