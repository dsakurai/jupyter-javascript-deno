FROM mcr.microsoft.com/vscode/devcontainers/base:ubuntu

USER root

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    build-essential \
 && rm -rf /var/lib/apt/lists/*

# Install Deno (official installer)

# Nix config
RUN curl -fsSL https://deno.land/x/install/install.sh | sh \
 && ln -s /root/.deno/bin/deno /usr/local/bin/deno


USER vscode

RUN mkdir -p ~/.config/nix \
 && echo "experimental-features = nix-command flakes" >> ~/.config/nix/nix.conf

CMD ["bash"]
