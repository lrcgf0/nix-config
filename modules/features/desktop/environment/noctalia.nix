{ inputs, config, ... }: {

  flake.modules.nixos.caches = {
    nix.settings = {
      extra-substituters = [ "https://noctalia.cachix.org" ];
      extra-trusted-public-keys = [ "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" ];
    };
  };
      
  flake.modules.homeManager.desktop = 
    { pkgs, ... }: {
    imports = [
      inputs.noctalia.homeModules.default
    ];

    home.sessionVariables = {
      QT_QPA_PLATFORMTHEME  = "gtk3";
    };

    home.packages = with pkgs; [
      nwg-look
    ];

    programs.noctalia-shell = {
      enable = true;
    };
  };
}
