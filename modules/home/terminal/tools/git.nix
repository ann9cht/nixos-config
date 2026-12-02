{
  programs = {
    gh.enable = true;

    git = {
      enable = true;
      settings = {
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;

        user = {
          name = "ann9cht";
          email = "90591960+ann9cht@users.noreply.github.com";
        };

        alias = {
          a = "add";
          aa = "add .";

          b = "branch";
          ba = "branch -a";
          bd = "branch -d";
          bdd = "branch -D";
          bm = "branch -m";

          c = "commit";
          cl = "clone";

          d = "diff";
          ds = "diff --staged";

          f = "fetch";
          fp = "fetch --prune";

          h = "show";
          h1 = "show HEAD^";
          h2 = "show HEAD^^";
          h3 = "show HEAD^^^";
          h4 = "show HEAD^^^^";
          h5 = "show HEAD^^^^^";

          p = "push";
          pl = "pull";

          rv = "revert";

          sw = "switch";
          swc = "switch -c";
        };
      };
    };
  };
}
