{
  imports = [
    ./fcitx5-lotus.nix
    ./fonts.nix
    ./qt.nix
    ./xdg.nix

    ./noctalia
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";
}
