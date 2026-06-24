#!/bin/bash

IMAGE=homeclimatehub-build
PROJECT_DIR="$(pwd)/firmware"
PORT="${2:-/dev/ttyACM0}"

# So device can be run

case "$1" in
shell)
  # Allows for container to run even if device is not connected
  DEVICE_ARGS=()
  if [ -e "$PORT" ]; then
    DEVICE_ARGS+=(--device="$PORT")
  fi
  docker run --rm -it "${DEVICE_ARGS[@]}" -v "$PROJECT_DIR:/project" "$IMAGE"
  ;;
build)
  docker run --rm -v "$PROJECT_DIR:/project" "$IMAGE" bash -ic "idf.py build"
  ;;
rebuild)
    docker run --rm -v "$PROJECT_DIR:/project" "$IMAGE" bash -ic "idf.py fullclean && idf.py build"
    ;;
flash)
  docker run --rm --device="$PORT" -v "$PROJECT_DIR:/project" "$IMAGE" bash -ic "idf.py flash"
  ;;
monitor)
  docker run --rm -it --device="$PORT" -v "$PROJECT_DIR:/project" "$IMAGE" bash -ic "idf.py monitor"
  ;;
esac
