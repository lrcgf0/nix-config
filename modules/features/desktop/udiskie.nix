{
  flake.modules.homeManager.desktop = {
    services.udiskie = {
      enable = true;

      tray = "auto";
      notify = true;
      automount = true;
    };
  };
}
