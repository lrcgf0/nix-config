{
  flake.modules.nixos.desktop = {
    services.cloudflare-warp.enable = true;
  };
}
