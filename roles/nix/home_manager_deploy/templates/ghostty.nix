{ ... }:

{
  programs.ghostty = {
    enable = true;

    settings = {
      theme = "Adwaita Dark";
      shell-integration-features = [
        "ssh-env"
      ];
      term = "xterm-256color";
      window-width = 60;
    };
  };
}
