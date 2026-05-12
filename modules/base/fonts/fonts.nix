{
  flake.modules.nixos.base = {
    fonts = {
      enableDefaultPackages = true;
/*
      packages = with pkgs; [
        noto-fonts-cjk-sans
        noto-fonts-cjk-serif
      ];
*/

      fontconfig = {
        defaultFonts = {
      	  serif = [ "DejaVu Serif" "noto-fonts-cjk-serif" ];
  	  sansSerif = [ "DejaVu Sans" "noto-fonts-cjk-sans" ];
        };
      };
    };
  };
}
