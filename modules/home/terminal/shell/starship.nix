{
  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = {
      add_newline = true;

      format = "[╭─](bright-black) $directory$git_branch$git_status$cmd_duration$line_break[╰─](bright-black) $character";

      directory = {
        format = "[󰉋  $path]($style) ";
        style = "bold blue";
        truncation_length = 3;
        truncation_symbol = "…/";
      };

      git_branch = {
        format = "[│](bright-black) [󰘬 $branch]($style) ";
        style = "bold purple";
      };

      git_status = {
        format = "([│](bright-black) $all_status$ahead_behind)";
        staged = "[+$count](bold green) ";
        modified = "[!$count](bold yellow) ";
        untracked = "[?$count](bold red) ";
        deleted = "[✘$count](bold red) ";
        ahead = "[⇡$count](bold cyan) ";
        behind = "[⇣$count](bold cyan) ";
      };

      cmd_duration = {
        min_time = 2000;
        format = "[│](bright-black) [󰥔 $duration]($style) ";
        style = "bold bright-black";
      };

      character = {
        success_symbol = "[󰄬](bold green)";
        error_symbol = "[󰅖](bold red)";
      };
    };
  };
}
