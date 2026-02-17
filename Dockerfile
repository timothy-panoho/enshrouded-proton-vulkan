FROM ghcr.io/parkervcp/steamcmd:proton

ENV DEBIAN_FRONTEND=noninteractive

RUN dpkg --add-architecture i386 && \
    apt-get update && \
    apt-get install -y --no-install-recommends \
        libvulkan1:amd64 \
        libvulkan1:i386 \
        mesa-vulkan-drivers:amd64 \
        mesa-vulkan-drivers:i386 \
        libgl1-mesa-dri:amd64 \
        libgl1-mesa-dri:i386 \
        libfreetype6:amd64 \
        libfreetype6:i386 \
        ca-certificates \
        wget \
        locales && \
    locale-gen en_US.UTF-8 && \
    update-ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p /usr/share/vulkan/icd.d

WORKDIR /home/container

CMD ["/bin/bash", "/entrypoint.sh"]
