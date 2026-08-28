{
  flake.modules.homeManager.sofia = 
    { inputs, pkgs, system, ... }:
    let
      stable = import inputs.nixpkgs-stable {
        system = pkgs.stdenv.hostPlatform.system;
        config.allowUnfree = true;
      };
    in {
      home.packages = [ 
        #stable.readest
        pkgs.readest
      ];
    };
}
