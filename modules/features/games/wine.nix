{
  flake.modules.nixos.games = 
  { inputs, pkgs, system, ... }:
  let
    stable = import inputs.nixpkgs-stable {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };
  in {
    environment.systemPackages = [
      stable.lutris
      pkgs.wineWow64Packages.base
      pkgs.winetricks
    ];

    hardware.graphics.enable32Bit = true;

/*
    programs.lutris = {
      enable = true;
      package = pkgs.lutris-free;
    };*/
  };
}
