#!/bin/bash

SCRIPT_REPO="https://git.videolan.org/git/ffmpeg/nv-codec-headers.git"
SCRIPT_COMMIT="n13.0.19.0"

ffbuild_enabled() {
    return 0
}

ffbuild_dockerbuild() {
    git clone --depth=1 --branch n13.0.19.0 "$SCRIPT_REPO" ffnvcodec
    cd ffnvcodec

    make PREFIX="$FFBUILD_PREFIX" install
}
