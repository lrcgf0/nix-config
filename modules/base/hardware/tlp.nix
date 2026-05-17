{
  flake.modules.nixos.base = {
    services.tlp = {
      enable = true;
    };
  };
}
