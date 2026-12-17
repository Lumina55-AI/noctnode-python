FROM ubuntu:24.04

ENV LANG=C.UTF-8

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      ca-certificates sudo python3 python3-venv python3-pip python-is-python3 \
 && rm -rf /var/lib/apt/lists/* \
 && python --version && sudo --version >/dev/null && test -r /etc/skel/.bashrc

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-python"
