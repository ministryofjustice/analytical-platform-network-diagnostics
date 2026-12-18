#checkov:skip=CKV_DOCKER_2: HEALTHCHECK not required - Health checks are implemented downstream of this image

FROM docker.io/library/ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd

LABEL org.opencontainers.image.vendor="Ministry of Justice" \
      org.opencontainers.image.authors="Analytical Platform (analytical-platform@digital.justice.gov.uk)" \
      org.opencontainers.image.title="Analytical Platform Network Diagnostics" \
      org.opencontainers.image.description="Minimal Ubuntu image with networking diagnostic tools installed" \
      org.opencontainers.image.url="https://github.com/ministryofjustice/analytical-platform-network-diagnostics"

ENV CONTAINER_GID="1000" \
    CONTAINER_UID="1000" \
    CONTAINER_USER="analyticalplatform" \
    CONTAINER_GROUP="analyticalplatform"

# User Configuration
RUN <<EOF
userdel --remove --force ubuntu

groupadd \
  --gid ${CONTAINER_GID} \
  ${CONTAINER_GROUP}

useradd \
  --uid ${CONTAINER_UID} \
  --gid ${CONTAINER_GROUP} \
  --create-home \
  --shell /bin/bash \
  ${CONTAINER_USER}
EOF

# Install networking diagnostic tools
RUN <<EOF
apt-get update --yes

apt-get install --yes \
  "apt=3.2.2ubuntu0.1" \
  "libapt-pkg7.0=3.2.2ubuntu0.1" \
  "curl=8.18.0-1ubuntu2.9" \
  "gpgv=2.4.8-4ubuntu3.2" \
  "gzip=1.14-1~exp2ubuntu1.1" \
  "iputils-ping=3:20250605-1ubuntu1" \
  "netcat-openbsd=1.234-1" \
  "traceroute=1:2.1.6-1build1" \
  "login.defs=1:4.17.4-2ubuntu3.2" \
  "passwd=1:4.17.4-2ubuntu3.2" \
  "libc6=2.43-2ubuntu2.8" \
  "libc-bin=2.43-2ubuntu2.8" \
  "libc-gconv-modules-extra=2.43-2ubuntu2.8" \
  "libpcre2-8-0=10.46-1ubuntu0.1" \
  "perl-base=5.40.1-7ubuntu0.7" \
  "libssl3t64=3.5.5-1ubuntu3.8" \
  "openssl-provider-legacy=3.5.5-1ubuntu3.8" \
  "bsdutils=1:2.41.3-3ubuntu2.4" \
  "libblkid1=2.41.3-3ubuntu2.4" \
  "libmount1=2.41.3-3ubuntu2.4" \
  "libsmartcols1=2.41.3-3ubuntu2.4" \
  "libuuid1=2.41.3-3ubuntu2.4" \
  "login=1:4.16.0-2+really2.41.3-3ubuntu2.4" \
  "mount=2.41.3-3ubuntu2.4" \
  "util-linux=2.41.3-3ubuntu2.4" \
  "zlib1g=1:1.3.dfsg+really1.3.1-1ubuntu3.2" \
  "gcc-16-base=16-20260322-1ubuntu1.1" \
  "libgcc-s1=16-20260322-1ubuntu1.1"
apt-get clean --yes
EOF

WORKDIR /home/${CONTAINER_USER}
USER ${CONTAINER_UID}:${CONTAINER_GID}
