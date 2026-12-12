{ inputs, pkgs, ... }:
{
  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    config.umbriel = {
      default = [ "umbriel" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" ];
    };
  };
}
