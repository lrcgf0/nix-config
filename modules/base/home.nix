{
  flake.modules.nixos.base = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
    };

    environment.pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];
  };

  flake.modules.homeManager.base = {
    programs.home-manager = {
      enable = true;
    };

    systemd.user.startServices = "sd-switch";
    
    services = {
      home-manager.autoExpire = {
	enable = true;
	frequency = "weekly";
	store.cleanup = true;
      };
    };
  };
}
