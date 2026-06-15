{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      localsend
      dua
      bitwarden-cli
    ];

    programs.fastfetch.enable = true;
  };
}
