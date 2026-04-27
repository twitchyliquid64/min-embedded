#!/bin/sh
set -e

# picotool needs PICO_SDK_PATH to point at a checked-out pico-sdk for headers.
export PICO_SDK_PATH="$(pwd)/pico-sdk-${MINIMAL_ARG_PICO_SDK_VERSION}"

case $(uname -m) in
  x86_64)  MARCH="-march=x86-64-v3" ;;
  aarch64) MARCH="-march=armv8-a" ;;
  *)       MARCH="" ;;
esac
export CFLAGS="$MARCH -O2 -pipe"
export CXXFLAGS="$CFLAGS"

cd "picotool-${MINIMAL_ARG_VERSION}"

cmake -B build -G Ninja \
  -DCMAKE_INSTALL_PREFIX=/usr \
  -DCMAKE_BUILD_TYPE=Release \
  -DPICOTOOL_FLAT_INSTALL=0

cmake --build build -j$(nproc)
DESTDIR="$OUTPUT_DIR" cmake --install build
