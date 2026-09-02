{
  flake.modules.homeManager.sofia = 
  { inputs, pkgs, ... }: 
  let
    stable = import inputs.nixpkgs-stable {
      system = pkgs.stdenv.hostPlatform.system;
      config.allowUnfree = true;
    };

    logseq-patch = pkgs.logseq.override {
      electron_39 = pkgs.electron_41;
    };
  in {
    home.packages = [
      inputs.logseq-nightly.packages.${pkgs.stdenv.hostPlatform.system}.logseq
      #pkgs.logseq-patch
    ];
  };
}
