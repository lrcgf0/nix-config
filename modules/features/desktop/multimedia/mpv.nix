{
  flake.modules.homeManager.desktop = {
    programs.mpv = {
      enable = true;
      config = {
        save-position-on-quit = true;
      };

      bindings = {
        "q" = "ignore"; # so that niri keybinding Alt+q can be used safely
        "Q" = "quit";
      };
    };
  };
}
