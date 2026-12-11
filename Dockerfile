FROM ghcr.io/rancher/ci-image/go1.27@sha256:941a56d299933d9094289633575a08614cb4b6faf39a30bf36e749556f685052

ARG TARGETARCH
RUN test "$TARGETARCH" = "amd64"

WORKDIR /
ADD --checksum=sha256:32711855a28dbf0942ceb7e0ac174d1dd00002d4990c41448a12ddec81aa9033 \
    --chmod=0755 \
    https://gosspublic.alicdn.com/ossutil/1.6.3/ossutil64 /usr/bin/ossutil
COPY --chmod=0755 aliyun-oss /usr/local/bin/aliyun-oss
ENTRYPOINT []
CMD ["/bin/bash"]