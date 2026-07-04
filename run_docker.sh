#!/bin/bash

set -euo pipefail

docker run --rm -it \
    --gpus all \
    --mount type=bind,src=$(pwd),dst=/workspace \
    -e USER=${USER} \
    attention-compare:${USER} \
    bash
