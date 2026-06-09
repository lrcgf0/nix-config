{
  flake.modules.homeManager.sofia = 
  { pkgs, ... }: 
  let
    logseq-patch = pkgs.logseq.override {
      electron_39 = pkgs.electron_40;
    };
  in {
    home.packages = with pkgs; [
      logseq-patch
    ];
  };
}
