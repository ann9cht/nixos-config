{
  programs.fastfetch = {
    enable = true;
    settings = {
      logo = {
        type = "data";
        position = "top";
        padding = {
          left = 6;
          top = 0;
        };
        source = ''
             _  ___      ____  ____
            / |/ (_)_ __/ __ \/ __/
           /    / /\ \ / /_/ /\ \
          /_/|_/_//_\_\\____/___/
        '';
      };
      display = {
        separator = "";
        key.width = 0;
      };
      modules = [
        {
          type = "custom";
          key = "  ╭───────────╮";
          format = "";
        }
        {
          type = "title";
          format = "{user-name}";
          key = "  │   user   │ ";
        }
        {
          type = "title";
          format = "{host-name}";
          key = "  │   hname  │ ";
        }
        {
          type = "os";
          format = "{pretty-name}";
          key = "  │ 󰻀  distro │ ";
        }
        {
          type = "kernel";
          format = "{release}";
          key = "  │   kernel │ ";
        }
        {
          type = "uptime";
          key = "  │   uptime │ ";
        }
        {
          type = "shell";
          format = "{pretty-name}";
          key = "  │   shell  │ ";
        }
        {
          type = "packages";
          format = "{nix-system} sys · {nix-user} user";
          key = "  │   pkgs   │ ";
        }
        {
          type = "memory";
          format = "{used} / {total}";
          key = "  │   memory │ ";
        }
        {
          type = "custom";
          key = "  ├───────────┤";
          format = "";
        }
        {
          type = "colors";
          symbol = "circle";
          key = "  │ 󰏘  colors │ ";
        }
        {
          type = "custom";
          key = "  ╰───────────╯";
          format = "";
        }
        { type = "break"; }
      ];
    };
  };
}
