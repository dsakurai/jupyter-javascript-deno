#!/usr/bin/env bash
set -euo pipefail

echo "Running post-create script..."


# Install deno from a pinned nixpkgs
nix profile add github:NixOS/nixpkgs/nixos-26.05#deno
deno jupyter --install

echo "Running post-create script done."
echo "Reload the window to use the Deno kernel."
