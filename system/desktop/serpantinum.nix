{ inputs, pkgs, ... }:
{
  imports = [ inputs.serpantinum.nixosModules.default ];

  programs.serpantinum.enable = true;

  environment.systemPackages = with pkgs; [
    pulseaudio # pactl
    evince # Xem trước pdf
  ];
}
