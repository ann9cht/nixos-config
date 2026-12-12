{ pkgs, ... }:
{
  imports = [
    ./inphic-b2.nix
    ./kdeconnect.nix
    ./onlyoffice.nix
    ./steam.nix
    ./waydroid.nix
  ];

  environment.systemPackages = [
    pkgs.antigravity-ide
  ];
}
