#!/bin/bash
# docker/run.sh 'COMMAND' : run COMMAND in the build container, in the source tree.
#   SRC    = the LineageOS source tree (required)
#   CCACHE = ccache directory (default: $SRC/../ccache)
# Build the image once: docker build -t lineage-z3-build docker/
set -e
: "${SRC:?set SRC to the source tree}"
SRC=$(readlink -f "$SRC"); CCACHE=${CCACHE:-$(dirname "$SRC")/ccache}
mkdir -p "$CCACHE" "$(dirname "$SRC")/builder-home"
docker run --rm ${DOCKER_TTY:+-it} -u "$(id -u):$(id -g)" \
  -v "$SRC:/src" -v "$CCACHE:/ccache" -v "$(dirname "$SRC")/builder-home:/home/builder" \
  -e HOME=/home/builder -e Z3_DEBUG_BUILD -w /src lineage-z3-build bash -c "$*"
