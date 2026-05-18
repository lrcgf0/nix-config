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
      QT_QPA_PLATFORMTHEME  = "qt6ct";
    };

    programs.noctalia-shell = {
      enable = true;

      settings = (builtins.fromJSON (builtins.readFile ./noctalia.json)).settings;
    };
  };
}
