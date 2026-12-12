{ pkgs, ... }:
{
  home.packages = with pkgs; [
    fd
    ripgrep

    android-tools
  ];

  programs = {
    bat = {
      enable = true;
      config = {
        pager = "less -FR";
      };
    };

    eza.enable = true;
    zoxide.enable = true;
  };
}
