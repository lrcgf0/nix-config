{
  flake.modules.nixos.desktop = 
  { pkgs, ... }: {
    environment.etc."xdg/menus/applications.menu".source = "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";
  };

  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      kdePackages.dolphin
      kdePackages.kservice
      kdePackages.ark
      pipewire
      kdePackages.ffmpegthumbs
      kdePackages.kdegraphics-thumbnailers
      kdePackages.qtimageformats
    ];
  };
}
