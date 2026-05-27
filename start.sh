#!/bin/bash
if [ ! -d /mnt/cdrom ]; then
  sudo mkdir -p /mnt/cdrom
fi

if command -v podman &> /dev/null; then
    CONTAINER_RUNTIME="podman"
elif command -v docker &> /dev/null; then
    CONTAINER_RUNTIME="docker"
else
    echo "ERROR: Podman / Docker not found on this system!" >&2
    exit 1
fi

sudo mount -o ro /dev/sr0 /mnt/cdrom
$CONTAINER_RUNTIME compose up -d
