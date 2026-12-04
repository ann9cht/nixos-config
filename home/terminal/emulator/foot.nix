{
  programs.foot = {
    enable = true;
    server.enable = true;

    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=12";
        pad = "8x8 center";
        selection-target = "both";
        include = "~/.config/foot/themes/noctalia";
      };

      scrollback = {
        lines = 20000;
        multiplier = 3.0;
      };

      cursor = {
        style = "beam";
        blink = "yes";
        beam-thickness = 1.5;
      };

      mouse.hide-when-typing = "yes";
      csd.preferred = "none";
    };
  };
}
