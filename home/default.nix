{ vars, ... }:
{
  imports = [
    ./apps
    ./desktop
    ./terminal
  ];

  home = {
    inherit (vars) username stateVersion;
    homeDirectory = vars.home;
  };

  manual.manpages.enable = false;
  programs.man.enable = false;
}
