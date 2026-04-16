FROM fedora:42

ARG AI_INSIDER_VERSION=0.9.1745

# hadolint ignore=DL3041,SC3037
RUN set -eux; \
    echo -e "\nminrate=200K\ntimeout=10\nretries=2\ninstall_weak_deps=False\n" >> /etc/dnf/dnf.conf; \
    dnf --assumeyes install aria2 iproute iputils nmap-ncat procps-ng socat; \
    dnf clean all

RUN set -eux; \
    aria2c --dir=/usr/bin "https://buff.systems/downloads/ai-insider-${AI_INSIDER_VERSION}-linux"; \
    chmod a+x /usr/bin/ai-insider-${AI_INSIDER_VERSION}-linux; \
    ln -sv /usr/bin/ai-insider-${AI_INSIDER_VERSION}-linux /usr/bin/ai-insider; \
    useradd --create-home --uid 7777 --user-group ai-insider

WORKDIR /home/ai-insider

USER 7777

RUN set -eux; \
    mkdir -v .local

ENTRYPOINT ["/bin/sh", "-c", "socat TCP-LISTEN:7778,fork,bind=0.0.0.0 TCP:127.0.0.1:7777 & ai-insider < /dev/null"]
