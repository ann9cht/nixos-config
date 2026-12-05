{ inputs, vars, ... }:
let
  wallpaper = "${vars.home}/Pictures/krishna4a6av/Gruvbox/grub-tree.jpg";

  sysmon = id: cy: settings: {
    name = "desktop-widget-${id}";
    value = {
      box_height = 0.0;
      box_width = 0.0;
      cx = 1486.5;
      inherit cy;
      output = "HDMI-A-2";
      placement_height = 900.0;
      placement_width = 1600.0;
      rotation = 0.0;
      type = "sysmon";
      inherit settings;
    };
  };

  button = id: cx: settings: {
    name = "desktop-widget-${id}";
    value = {
      box_height = 0.0;
      box_width = 0.0;
      inherit cx;
      cy = 607.0;
      output = "HDMI-A-2";
      placement_height = 900.0;
      placement_width = 1600.0;
      rotation = 0.0;
      type = "button";
      settings = {
        background = true;
        variant = "default";
      }
      // settings;
    };
  };
in
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;

    settings = {
      audio = {
        enable_sounds = true;
        sound_volume = 1.0;
      };

      bar = {
        order = [ "bar" ];
        bar = {
          start = [
            "launcher"
            "wallpaper"
            "media"
          ];
          center = [
            "workspaces"
            "clock"
          ];
          end = [
            "tray"
            "notifications"
            "network"
            "bluetooth"
            "battery"
            "volume"
            "control-center"
            "session"
          ];
          margin_edge = 8;
          margin_ends = 250;
          radius = 18;
        };
      };

      bluetooth = {
        connect_when_enabled = true;
        connection_notifications = true;
      };

      brightness.enable_ddcutil = true;

      control_center.shortcuts = [
        { type = "caffeine"; }
        { type = "nightlight"; }
        { type = "power_profile"; }
      ];

      hot_corners.enabled = true;
      location.address = "Vinh";

      shell = {
        settings_window_translucent = true;
        launcher.app_grid = true;
        screen_corners.enabled = true;
        polkit_agent = true;
      };

      theme = {
        builtin = "Noctalia";
        community_palette = "Oxocarbon";
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-content";
        templates.builtin_ids = [
          "btop"
          "gtk3"
          "gtk4"
          "kitty"
          "luciole"
          "qt"
          "umbriel"
        ];
      };

      wallpaper.default.path = wallpaper;
      widget.tray.hide_passive = false;

      desktop_widgets = {
        schema_version = 2;
        widget_order = [
          "desktop-widget-0000000000000002"
          "desktop-widget-0000000000000003"
          "desktop-widget-0000000000000008"
          "desktop-widget-000000000000000a"
          "desktop-widget-000000000000000c"
          "desktop-widget-000000000000000f"
          "desktop-widget-0000000000000010"
          "desktop-widget-0000000000000011"
        ];
        grid = {
          cell_size = 8;
          major_interval = 4;
          visible = true;
        };

        widget = builtins.listToAttrs [
          (sysmon "0000000000000002" 827.5 {
            background = true;
            stat = "ram_pct";
            stat2 = "";
          })
          (sysmon "0000000000000003" 696.5 {
            background = true;
            display = "graph";
            stat = "cpu_usage";
            stat2 = "cpu_temp";
          })
          {
            name = "desktop-widget-0000000000000008";
            value = {
              box_height = 0.0;
              box_width = 0.0;
              cx = 158.0;
              cy = 740.0;
              output = "HDMI-A-2";
              placement_height = 900.0;
              placement_width = 1600.0;
              rotation = 0.0;
              type = "fancy_audio_visualizer";
              settings.background = false;
            };
          }
          {
            name = "desktop-widget-000000000000000c";
            value = {
              box_height = 0.0;
              box_width = 0.0;
              cx = 1446.5;
              cy = 176.75;
              output = "HDMI-A-2";
              placement_height = 900.0;
              placement_width = 1600.0;
              rotation = 0.0;
              type = "weather";
              settings = {
                background = false;
                color = "on_primary";
                shadow = false;
                show_forecast = false;
              };
            };
          }
          (button "000000000000000a" 1560.0 {
            command = "noctalia msg settings-open";
            glyph = "settings";
            label = "";
          })
          (button "000000000000000f" 1512.0 {
            command = "obsidian";
            glyph = "edit";
            label = "";
          })
          (button "0000000000000010" 1460.0 {
            command = "onlyoffice-desktopeditors";
            glyph = "brand-office";
          })
          (button "0000000000000011" 1412.0 {
            command = "helium";
            glyph = "world";
          })
        ];
      };
    };
  };
}
