{
  flake.modules.homeManager.games = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      #wine
      #winetricks
    ];

    programs.lutris.enable = true;
  };
}
