{ lib, ... }:
let
  lua = lib.generators.mkLuaInline;

  autostart = [
    "fcitx5 -d"
    "kdeconnect-indicator"
  ];
in
{
  wayland.windowManager.hyprland.settings = {
    on = {
      _args = [
        "hyprland.start"
        (lua ''
          function()
          ${lib.concatMapStringsSep "\n" (c: ''hl.exec_cmd("${c}")'') autostart}
          end
        '')
      ];
    };
  };
}
