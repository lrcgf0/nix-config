{
  flake.modules.nixos.base = {
    zramSwap.enable = true;

    swapDevices = [
      {
        device = "/swapfile";
        size = 4096;
      }
    ];
  };
}
