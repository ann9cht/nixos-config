{
  programs.umbriel.settings = {
    window_rule = [
      { blur = true; } # blur toàn bộ cửa sổ

      {
        match.app_id = "^dev.noctalia.Noctalia$";
        default_floating = true;
        default_floating_size_px = {
          width = 1020;
          height = 700;
        };
      }
      {
        match.app_id = "^dev.noctalia.UmbrielSharePicker$";
        default_floating = true;
        default_floating_size_px = {
          width = 800;
          height = 600;
        };
      }
      {
        match.app_id = "^dev.noctalia.luciole$";
        default_floating = true;
        default_floating_size = {
          width = 0.54;
          height = 0.64;
        };
        default_position = {
          x = 64;
          y = 64;
          anchor = "bottom_right";
        };
      }
      {
        match.app_id = "^kitty$";
        default_floating = true;
        default_floating_size = {
          width = 0.33;
          height = 0.55;
        };
        default_position = {
          x = 64;
          y = 64;
          anchor = "top_left";
        };
      }
      {
        match.app_id = "^org.kde.kdeconnect.app$";
        default_floating = true;
        default_floating_size_px = {
          width = 810;
          height = 540;
        };
      }
      {
        match.app_id = "^org.fcitx.$";
        default_floating = true;
        default_floating_size_px = {
          width = 810;
          height = 540;
        };
      }
      {
        match.app_id = "^org.fcitx.Fcitx5.Addon.Lotus.Settings$";
        default_floating = true;
        default_floating_size_px = {
          width = 810;
          height = 540;
        };
      }
      {
        match.app_id = "^zen-beta$";
        default_scrolling_extent = 1.0;
      }
      {
        match.app_id = "^helium$";
        default_scrolling_extent = 1.0;
      }
      {
        match.app_id = "^codium$";
        default_scrolling_extent = 1.0;
      }
      {
        match.app_id = "^ONLYOFFICE$";
        default_scrolling_extent = 1.0;
      }
      {
        match.title = "^(Picture-in-Picture|Picture in picture)$";
        default_floating = true;
        default_maximize = false;
        default_position = {
          x = 20;
          y = 20;
          anchor = "bottom_right";
        };
      }
      {
        match.title = "^notificationtoasts_.+_desktop";
        default_position = {
          x = 0;
          y = 0;
          anchor = "bottom_right";
        };
        default_focused = false;
        default_pinned = true;
      }
    ];
  };
}
