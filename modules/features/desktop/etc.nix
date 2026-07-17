{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      dua
      f2

      bitwarden-cli
      zoom-us

      visidata
    ];

    programs.fastfetch.enable = true;
  };
}
