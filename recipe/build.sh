#!/bin/bash

set -eu

mkdir -p build
cd build

# ThermoFun always needs autodiff. Where autodiff has no conda package (linux-aarch64, linux-ppc64le, python 3.15),
# the recipe gives its source in autodiff-src; CMake then builds and installs it with ThermoFun, without downloading.
AUTODIFF_SOURCE=()
if [ -d "$SRC_DIR/autodiff-src" ]; then
    AUTODIFF_SOURCE=(-DFETCHCONTENT_SOURCE_DIR_AUTODIFF="$SRC_DIR/autodiff-src" -DFETCHCONTENT_FULLY_DISCONNECTED=ON)
fi
echo "autodiff source: ${AUTODIFF_SOURCE[*]+${AUTODIFF_SOURCE[*]}}"

# Configure step
cmake \
      -DPYTHON_EXECUTABLE:FILEPATH="$PYTHON" \
      -DTHERMOFUN_PYTHON_INSTALL_PREFIX="$PREFIX" \
      -DCMAKE_BUILD_TYPE=Release \
      -DCMAKE_INSTALL_PREFIX="$PREFIX" \
      -DCMAKE_INSTALL_LIBDIR=$PREFIX/lib \
      ${AUTODIFF_SOURCE[@]+"${AUTODIFF_SOURCE[@]}"} \
      ..
# Build step
make -j${CPU_COUNT}
make install
