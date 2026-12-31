FROM ghcr.io/actions/actions-runner:latest
USER root
RUN apt-get update && apt-get install -y --no-install-recommends iptables nftables e2fsprogs && apt-get clean
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg -o /usr/share/keyrings/githubcli-archive-keyring.gpg \
  && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" > /etc/apt/sources.list.d/github-cli.list \
  && apt-get update && apt-get install -y --no-install-recommends build-essential pkg-config cmake python3-pip python3-venv python-is-python3 zip xz-utils zstd bzip2 wget rsync file gettext-base bc time git-lfs sqlite3 docker-compose-v2 netcat-openbsd iputils-ping dnsutils iproute2 libssl-dev gh \
  && apt-get clean && rm -rf /var/lib/apt/lists/*
RUN node=$(ls -d /home/runner/externals/node[0-9]* 2>/dev/null | grep -v _alpine | sort -V | tail -n 1) \
  && { [ -z "$node" ] || { ln -sf "$node"/bin/* /usr/local/bin/ \
    && echo prefix=/usr/local > "$node"/lib/node_modules/npm/npmrc \
    && mkdir -p /usr/local/lib/node_modules \
    && chown runner /usr/local/bin /usr/local/lib/node_modules; }; }
COPY --chmod=755 start.sh /usr/local/bin/relayrunner-start
