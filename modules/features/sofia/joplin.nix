{
  flake.modules.homeManager.sofia = {
    programs.joplin-desktop = {
      enable = true;
      settings = {
        "sync.target" = 3;
        "sync.interval" = 600;
      };
    };
  };
}
