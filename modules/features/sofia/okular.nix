{
  flake.modules.homeManager.sofia = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      kdePackages.okular
    ];
  };
}
