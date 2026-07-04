#!/bin/bash

set -euo pipefail

docker build \
    --build-arg UID=$(id -u) \
    --build-arg GID=$(id -g) \
    --build-arg USERNAME=${USER} \
    -f docker/Dockerfile \
    -t attention-compare:${USER} \
    .
