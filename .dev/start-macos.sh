#!/bin/bash

docker run -it --rm \
    --name macos \
    -e "VERSION=15" \
    -e "AUDIO=Y" \
    -e "RAM_SIZE=16G" \
    -e "CPU_CORES=8" \
    -p 8006:8006 \
    --device=/dev/kvm \
    --device=/dev/net/tun \
    --cap-add NET_ADMIN \
    -v "./.dev/macos:/storage" \
    --stop-timeout 120 docker.io/dockurr/macos