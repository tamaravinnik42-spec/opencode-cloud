FROM ghcr.io/anomalyco/opencode:2.4.1

USER root
RUN apk add --no-cache git bash curl ca-certificates 2>/dev/null || true
RUN mkdir -p /data /workspace

ENV XDG_DATA_HOME=/data
ENV XDG_CONFIG_HOME=/data/config

WORKDIR /workspace

ENTRYPOINT []
CMD ["sh", "-c", "exec opencode serve --hostname 0.0.0.0 --port ${PORT:-10000}"]
