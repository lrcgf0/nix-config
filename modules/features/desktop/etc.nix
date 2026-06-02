{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
    ];

    programs.fastfetch.enable = true;
  };
}
