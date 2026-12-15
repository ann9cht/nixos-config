{
  programs.zen-browser.profiles.default =
    let
      color = red: green: blue: {
        inherit red green blue;
        algorithm = "analogous";
        type = "explicit-lightness";
        lightness = 55;
      };
    in
    {
      spaces."Bảo An" = {
        position = 1000;

        theme = {
          type = "gradient";
          colors = [
            (color 107 125 174)
            (color 144 107 174)
            (color 107 174 168)
          ];
          opacity = 0.5;
          texture = 0.0;
        };

        pins = {
          "Facebook" = {
            url = "https://www.facebook.com";
            position = 101;
            isEssential = true;
          };
          "YouTube" = {
            url = "https://www.youtube.com";
            position = 102;
            isEssential = true;
          };
          "GitHub" = {
            url = "https://github.com";
            position = 103;
            isEssential = true;
          };
          "ChatGPT" = {
            url = "https://chatgpt.com";
            position = 104;
            isEssential = true;
          };
          "Crowdin" = {
            url = "https://crowdin.com/profile";
            position = 105;
            isEssential = true;
          };
          "Zalo" = {
            url = "https://chat.zalo.me";
            position = 106;
            isEssential = true;
          };
          "Claude" = {
            url = "https://claude.ai";
            position = 107;
            isEssential = true;
          };
          "Proton Mail" = {
            url = "https://mail.proton.me";
            position = 108;
            isEssential = true;
          };
          "Telegram" = {
            url = "https://web.telegram.org/a/";
            position = 109;
            isEssential = true;
          };

          "Google" = {
            position = 110;
            isFolderCollapsed = true;

            pins = {
              "Gemini" = {
                url = "https://gemini.google.com/u/1/app?hl=vi";
                position = 1101;
              };
              "Gmail" = {
                url = "https://mail.google.com/mail/u/0/#inbox";
                position = 1102;
              };
              "Drive" = {
                url = "https://drive.google.com/drive/my-drive?hl=vi";
                position = 1103;
              };
              "Translate" = {
                url = "https://translate.google.com.vn/?sl=auto&tl=vi&op=translate";
                position = 1104;
              };
              "Docs" = {
                url = "https://docs.google.com/document/u/1/?hl=vi&pli=1";
                position = 1105;
              };
              "Photos" = {
                url = "https://photos.google.com/?pli=1";
                position = 1106;
              };
              "Calendar" = {
                url = "https://calendar.google.com/calendar/u/0/r?pli=1";
                position = 1107;
              };
              "Keep" = {
                url = "https://keep.google.com/u/0/";
                position = 1108;
              };
            };
          };
        };
      };
    };
}
