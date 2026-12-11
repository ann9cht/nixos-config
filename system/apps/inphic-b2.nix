{ inputs, ... }:
{
  imports = [ inputs.inphic-b2.nixosModules.default ];

  programs.inphic-b2 = {
    enable = true;
    systemd.enable = true;
    terminals = [ "kitty" ];
  };
}
