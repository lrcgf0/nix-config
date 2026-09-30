{
  flake.modules.homeManager.sofia = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      libreoffice
      texliveFull
    ];
  };
}
