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
      pkgs.lutris
      pkgs.wineWowPackages.stagingFull
      pkgs.wineWow64Packages.base
      pkgs.winetricks
      pkgs.adwaita-icon-theme
    ];

    hardware.graphics.enable32Bit = true;

/*
    programs.lutris = {
      enable = true;
      package = pkgs.lutris-free;
    };*/
  };
}
