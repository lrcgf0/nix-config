{
  flake.modules.nixos.base = {
    programs.nh = {
      enable = true;
      clean.enable = true;
      clean.extraArgs = "--keep-since 3d --keep 3";
      flake = "/home/baunaa/nix-config";
    };
  };
}
