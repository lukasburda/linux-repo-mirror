#!/bin/bash
if command -v podman &> /dev/null; then
    CONTAINER_RUNTIME="podman"
elif command -v docker &> /dev/null; then
    CONTAINER_RUNTIME="docker"
else
    echo "ERROR: Podman / Docker not found on this system!" >&2
    exit 1
fi

sudo umount ./data
$CONTAINER_RUNTIME compose down
