# LineageOS 24.0 build host for the Xperia Z3 (shinano). Toolchains come from the source tree's
# prebuilts; this image supplies only the host packages from the LineageOS build guide, plus repo.
FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive LANG=C.UTF-8 LC_ALL=C.UTF-8
RUN apt-get update && apt-get install -y --no-install-recommends \
      bc bison build-essential ccache curl ca-certificates flex g++-multilib gcc-multilib git git-lfs \
      gnupg gperf imagemagick lib32readline-dev lib32z1-dev libelf-dev liblz4-tool lz4 libsdl1.2-dev \
      libssl-dev libxml2 libxml2-utils lzop pngcrush rsync schedtool squashfs-tools xsltproc zip unzip \
      zlib1g-dev python3 python-is-python3 python3-protobuf libncurses-dev lib32ncurses-dev \
      openssl procps file cpio kmod xxd fontconfig \
    && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL https://storage.googleapis.com/git-repo-downloads/repo -o /usr/local/bin/repo \
    && chmod a+rx /usr/local/bin/repo
# Run as the invoking uid (docker run -u); HOME is bind-mounted per run for git/repo config + ccache.
ENV USE_CCACHE=1 CCACHE_EXEC=/usr/bin/ccache CCACHE_DIR=/ccache
WORKDIR /src
