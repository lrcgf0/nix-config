{
  flake.modules.homeManager.sofia = {
    programs.joplin-desktop = {
      enable = true;
      sync.target = "onedrive";
      sync.interval = "5m";
    };
  };
}
