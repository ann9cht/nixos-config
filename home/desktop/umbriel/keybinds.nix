{ lib, ... }:
let
  ws = map toString (lib.range 1 9);
in
{
  programs.umbriel.settings = {
    keybinds = {
      # apps
      "Mod+T" = {
        action = "spawn kitty";
        repeat = false;
      };
      "Mod+B" = {
        action = "spawn kitty -e btop --force-utf";
        repeat = false;
      };
      "Mod+E" = {
        action = "spawn luciole";
        repeat = false;
      };
      "Mod+C" = {
        action = "spawn codium";
        repeat = false;
      };
      "Mod+Z" = {
        action = "spawn zen-beta";
        repeat = false;
      };

      # noctalia
      "Mod+S" = {
        action = "spawn noctalia msg settings-toggle";
        repeat = false;
      };
      "Mod+Space" = {
        action = "spawn noctalia msg panel-toggle launcher";
        repeat = false;
      };
      "Mod+V" = {
        action = "spawn noctalia msg panel-toggle clipboard";
        repeat = false;
      };
      "Mod+X" = {
        action = "spawn noctalia msg panel-toggle session";
        repeat = false;
      };
      "Mod+Shift+C" = {
        action = "spawn noctalia msg color-pick";
        repeat = false;
      };
      "Mod+Tab" = {
        action = "spawn noctalia msg window-switcher";
        repeat = false;
      };

      # chụp màn hình
      "Mod+P" = {
        action = "spawn noctalia msg screenshot-window";
        repeat = false;
      };
      "Mod+Ctrl+P" = {
        action = "spawn noctalia msg screenshot-fullscreen";
        repeat = false;
      };
      "Mod+Shift+S" = {
        action = "spawn noctalia msg screenshot-region";
        repeat = false;
      };
      "Mod+Alt+S" = {
        action = "spawn noctalia msg screenshot-annotate";
        repeat = false;
      };

      # phiên
      "Mod+Q" = {
        action = "window-close";
        repeat = false;
      };
      "Mod+Escape" = "session-quit";
      "Mod+Shift+Escape" = {
        action = "shortcuts-inhibit-toggle";
        allow_when_inhibited = true;
        repeat = false;
      };

      # nhạc/video, âm lượng, độ sáng
      "XF86AudioRaiseVolume" = {
        action = "spawn noctalia msg volume-up";
        allow_when_locked = true;
      };
      "XF86AudioLowerVolume" = {
        action = "spawn noctalia msg volume-down";
        allow_when_locked = true;
      };
      "XF86AudioMute" = {
        action = "spawn noctalia msg volume-mute";
        allow_when_locked = true;
        repeat = false;
      };
      "XF86AudioPlay" = {
        action = "spawn noctalia msg media toggle";
        allow_when_locked = true;
        repeat = false;
      };
      "XF86AudioNext" = {
        action = "spawn noctalia msg media next";
        allow_when_locked = true;
      };
      "XF86AudioPrev" = {
        action = "spawn noctalia msg media previous";
        allow_when_locked = true;
      };
      "XF86MonBrightnessUp" = {
        action = "spawn noctalia msg brightness-up";
        allow_when_locked = true;
      };
      "XF86MonBrightnessDown" = {
        action = "spawn noctalia msg brightness-down";
        allow_when_locked = true;
      };

      # focus, di chuyển
      "Mod+Left" = "window-focus-left";
      "Mod+Down" = "window-focus-down";
      "Mod+Up" = "window-focus-up";
      "Mod+Right" = "window-focus-right";
      "Mod+F1" = "window-focus-next";
      "Mod+Shift+Left" = "column-move-left";
      "Mod+Shift+Down" = "window-move-down";
      "Mod+Shift+Up" = "window-move-up";
      "Mod+Shift+Right" = "column-move-right";

      # bố cục, trạng thái cửa sổ
      "Mod+Alt+Space" = {
        action = "window-toggle-floating";
        repeat = false;
      };
      "Mod+Shift+Tab" = {
        action = "window-focus-switch-floating";
        repeat = false;
      };
      "Mod+Alt+P" = {
        action = "window-toggle-pinned";
        repeat = false;
      };
      "Mod+F" = {
        action = "window-toggle-maximize";
        repeat = false;
      };
      "Mod+R" = "window-cycle-primary-extent";
      "Mod+Shift+R" = "window-cycle-primary-extent-back";
      "Mod+Minus" = "window-modify-primary-extent -0.02";
      "Mod+Equal" = "window-modify-primary-extent +0.02";
      "Mod+Ctrl+Minus" = "window-modify-secondary-extent -0.02";
      "Mod+Ctrl+Equal" = "window-modify-secondary-extent +0.02";
      "Mod+Comma" = "window-consume-left";
      "Mod+Period" = "window-consume-right";
      "Mod+Ctrl+Comma" = "window-consume-from-left";
      "Mod+Ctrl+Period" = "window-consume-from-right";
      "Mod+W" = {
        action = "column-toggle-tabbed";
        repeat = false;
      };
      "Mod+Alt+Right" = "column-focus-tab-next";
      "Mod+Alt+Left" = "column-focus-tab-previous";
      "Mod+WheelUp" = "window-focus-left";
      "Mod+WheelDown" = "window-focus-right";
      "Mod+Alt+Tab" = {
        action = "overview-toggle";
        repeat = false;
      };

      # Scratchpad
      "Mod+Alt+A" = {
        action = "window-move-to-scratchpad";
        repeat = false;
      };
      "Mod+A" = "scratchpad-toggle";
      "Mod+Shift+A" = {
        action = "window-restore-from-scratchpad";
        repeat = false;
      };
      "Mod+Alt+F1" = "scratchpad-focus-next";
    }
    // lib.genAttrs' ws (n: lib.nameValuePair "Mod+${n}" "workspace-switch --index ${n}")
    // lib.genAttrs' ws (n: lib.nameValuePair "Mod+Alt+${n}" "window-move-to-workspace --index ${n}");
  };
}
