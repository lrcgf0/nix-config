{
  flake.modules.homeManager.sofia = 
  { inputs, pkgs, ... }: 
  let
    stable = import inputs.nixpkgs-stable {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };

    logseq-patch = pkgs.logseq.override {
      electron_39 = pkgs.electron_40;
    };
  in {
    home.packages = with pkgs; [
      logseq-patch
    ];
  };
}
