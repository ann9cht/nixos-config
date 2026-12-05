{ inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      shell.polkit_agent = true;
      audio = {
        enable_sounds = true;
        sound_volume = 1.0;
      };
      widget.tray.hide_passive = false;
    };
  };
}
