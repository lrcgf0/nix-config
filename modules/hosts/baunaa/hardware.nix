{
  flake.modules.nixos."hosts/baunaa" = { imports = [ ./_hardware-configuration.nix ]; };
}
