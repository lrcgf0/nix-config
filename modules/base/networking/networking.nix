{
  flake.modules.nixos.base = {
    networking = {
      hostName = "baunaa";
      networkmanager.enable = true;
      firewall.allowedTCPPorts = [ 5173 8000 ];
    };
  };
}
