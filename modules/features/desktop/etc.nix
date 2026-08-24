{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      unzip
      unar
      dua
      f2

      wev

      bitwarden-cli
      #zoom-us
    ];

    programs.fastfetch.enable = true;
  };
}
