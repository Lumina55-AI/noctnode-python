FROM ubuntu:24.04

ENV LANG=C.UTF-8

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      ca-certificates sudo git curl wget openssh-server vim nano tmux less jq htop file unzip procps iproute2 bind9-dnsutils iputils-ping \
      python3 python3-venv python3-pip python-is-python3 \
 && rm -f /etc/ssh/ssh_host_* \
 && rm -rf /var/lib/apt/lists/* \
 && test -f /usr/lib/python3.12/EXTERNALLY-MANAGED \
 && python --version && sudo --version >/dev/null && test -r /etc/skel/.bashrc

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-python"
