{
  programs.firefox = {
    enable = true;

    languagePacks = [ "vi" ];

    preferencesStatus = "default";
    preferences =
      let
        pin = label: url: { inherit label url; };
      in
      {
        "layout.spellcheckDefault" = 0;
        "dom.events.testing.asyncClipboard" = true;
        "browser.toolbars.bookmarks.visibility" = "never";
        "browser.newtabpage.activity-stream.widgets.enabled" = false;
        "browser.newtabpage.activity-stream.widgets.sportsWidget.enabled" = false;
        "browser.newtabpage.activity-stream.topSitesRows" = 2;
        "browser.newtabpage.pinned" = builtins.toJSON [
          (pin "Facebook" "https://facebook.com/")
          (pin "Youtube" "https://youtube.com/")
          (pin "Crowdin" "https://crowdin.com/profile")
          (pin "GitHub" "https://github.com/")
          (pin "ChatGPT" "https://chatgpt.com/")
          (pin "Claude" "https://claude.ai/")
          (pin "Telegram" "https://web.telegram.org/a/")
          (pin "Zalo" "https://chat.zalo.me/")
          (pin "Gemini" "https://gemini.google.com/")
          (pin "Gmail" "https://mail.google.com/mail/u/0/#inbox")
          (pin "Drive" "https://drive.google.com/drive/u/1/home")
          (pin "Ghi chú" "https://keep.google.com/u/1/")
          (pin "Tài liệu" "https://docs.google.com/document/u/0/")
          (pin "Ảnh" "https://photos.google.com/u/1/?pli=1&pageId=none")
          (pin "Lịch" "https://calendar.google.com/calendar/u/1/r")
          (pin "Dịch" "https://translate.google.com.vn/?sl=auto&tl=vi&op=translate")
        ];
      };

    policies.ExtensionSettings =
      let
        moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
      in
      {
        "uBlock0@raymondhill.net" = {
          install_url = moz "ublock-origin";
          installation_mode = "force_installed";
        };
        "jid1-wC71d7poAZYEGA@jetpack" = {
          install_url = moz "ddict";
          installation_mode = "force_installed";
        };
        "{b9db16a4-6edc-47ec-a1f4-b86292ed211d}" = {
          install_url = moz "video-downloadhelper";
          installation_mode = "force_installed";
        };
      };
  };
}
