{ pkgs, ... }:
{
  imports = [
    ./fcitx5.nix
    ./office.nix
    ./steam.nix
    ./waydroid.nix
  ];

  environment.systemPackages = [
    pkgs.antigravity-ide
  ];
}
