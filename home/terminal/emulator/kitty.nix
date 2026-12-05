{
  programs.kitty = {
    enable = true;

    settings = {
      font_family = "JetBrainsMono Nerd Font Mono";
      font_size = "12.0";
      modify_font = "cell_height 110%";

      cursor_shape = "beam";
      cursor_beam_thickness = "1";
      cursor_trail = 1;

      hide_window_decorations = "yes";
      window_padding_width = 8;
      remember_window_size = "no";
      confirm_os_window_close = 0;

      scrollback_lines = 20000;
      wheel_scroll_min_lines = 3;

      enable_audio_bell = "no";
      copy_on_select = "clipboard";
      open_url_with = "default";
      notify_on_cmd_finish = "unfocused 10.0";
      shell_integration = "enabled";
    };

    extraConfig = ''
      include themes/noctalia.conf
    '';
  };
}
