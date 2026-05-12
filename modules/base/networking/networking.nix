{
  flake.modules.nixos.base = {
    networking = {
      hostName = "baunaa";
      networkmanager.enable = true;
    };
  };
}
