{
  flake.modules.nixos.base = {
    users.users.baunaa = {
      isNormalUser = true;
      description = "baunaa";
      extraGroups = [ "networkmanager" "wheel" ];
    };
  };
}
