{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      localsend
      dua
      bitwarden-cli
      zoom-us
    ];

    programs.fastfetch.enable = true;
  };
}
