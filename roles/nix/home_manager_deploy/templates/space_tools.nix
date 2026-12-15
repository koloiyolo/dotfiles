{ pkgs, ... }:

{
  home.packages = [

    (pkgs.callPackage (pkgs.fetchFromGitHub {
      owner = "koloiyolo";
      repo = "ccsds_parsers";
      rev = "4273a6e5b6b5477370f6c61a3877f10aeedeed1d";
      hash = "sha256-9YGh8+GUlnVz5DNWeWmtAq8oXcgCgW6rzR8EOWfBoXI=";
    }) { })
  ];
}
