# Lingkungan build SeeOS: Debian trixie + live-build
FROM debian:trixie

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
        live-build debootstrap squashfs-tools xorriso \
        grub-pc-bin grub-efi-amd64-bin grub-efi-amd64-signed shim-signed \
        mtools dosfstools syslinux syslinux-common isolinux syslinux-utils \
        rsync ca-certificates cpio zstd \
    && rm -rf /var/lib/apt/lists/*

COPY docker/entrypoint.sh /usr/local/bin/seeos-build
RUN chmod +x /usr/local/bin/seeos-build

WORKDIR /work
ENTRYPOINT ["/usr/local/bin/seeos-build"]
