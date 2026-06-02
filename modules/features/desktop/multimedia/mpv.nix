{
  flake.modules.homeManager.desktop = {
    programs.mpv = {
      enable = true;
      config = {
        save-position-on-quit = true;
      };
    };
  };
}
