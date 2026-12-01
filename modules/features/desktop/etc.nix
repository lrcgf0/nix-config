{
  flake.modules.nixos.desktop = {
  };
  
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

      portfolio
    ];

    programs.fastfetch.enable = true;
  };
}
