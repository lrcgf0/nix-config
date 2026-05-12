{
  flake.modules.homeManager.shell =
    { pkgs, ... }:
    let
      rebuild = pkgs.writeShellApplication {
        name = "rebuild";
	text = "sudo nixos-rebuild switch --flake ~/nix-config#baunaa";
      };

      rt = pkgs.writeShellApplication {
        name = "rt";
	text = "sudo nixos-rebuild test --flake ~/nix-config#baunaa";
      };
    in {
      home.packages = with pkgs; [
        rebuild
	rt
      ];
    };
}   
