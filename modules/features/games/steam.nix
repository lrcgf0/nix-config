{
  flake.modules.nixos.games = {
    nixpkgs.overlays = [
      (final: prev: {
        steam = prev.steam.override {
      extraPkgs = pkgs: with pkgs; [ gamemode ];
	  extraArgs = "-cef-disable-gpu-compositing";
	};
      })
    ];

    programs.steam.enable = true;

    programs.gamescope.enable = true;
  };
}
