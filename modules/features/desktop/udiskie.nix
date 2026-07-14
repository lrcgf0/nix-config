{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      udiskie
    ];
      
    services.udiskie = {
      enable = true;

      tray = "auto";
      notify = true;
      automount = true;
    };
  };
}
