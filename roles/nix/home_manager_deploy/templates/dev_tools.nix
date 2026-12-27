{ pkgs }:

with pkgs;
[
  pre-commit
  gcc
  cmake

  just-lsp
  just

  # Rust
  cargo
  rustc
  clippy
  rust-analyzer
  rustfmt
  cargo-deny

  # Python
  ruff
  ty
  uv
  poetry

  # Nix
  nixd
  nixfmt
]
