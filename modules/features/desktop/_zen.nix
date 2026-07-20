{
  flake.modules.nixos.desktop = 
    { inputs, pkgs, ... }: {
      environment.systemPackages = [
        inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
