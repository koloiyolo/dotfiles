{ pkgs }:

with pkgs;
[
  pre-commit
  gcc
  cmake

  just-lsp
  just
  gitlab-ci-ls

  # Rust
  cargo
  rustc
  clippy
  rust-analyzer
  rustfmt
  cargo-deny
  cargo-fuzz

  # Python
  ruff
  ty
  uv
  poetry

  # Nix
  nixd
  nixfmt
]
