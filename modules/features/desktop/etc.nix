{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      localsend
      dua
    ];

    programs.fastfetch.enable = true;
  };
}
