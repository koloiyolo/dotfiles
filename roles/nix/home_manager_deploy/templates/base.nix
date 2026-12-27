{ pkgs, ... }:

{
  home.username = "{{ ansible_user }}";
  home.homeDirectory = "/home/{{ ansible_user }}";

  home.stateVersion = "26.05";

  home.packages = [
    pkgs.bat
    pkgs.eza
    pkgs.ripgrep
    pkgs.dust
    pkgs.hyperfine
    pkgs.fzf
    pkgs.fastfetch
    pkgs.git
    pkgs.zoxide
    pkgs.tree
    pkgs.tcpdump
    pkgs.tmux
    pkgs.htop
  ];

  home.file = {
  };

  home.sessionVariables = {
    EDITOR = "hx";
  };

  programs.home-manager.enable = true;

  imports = [
    ./fish.nix
    ./helix.nix
    ./git.nix
    ./btop.nix
  ];
}
