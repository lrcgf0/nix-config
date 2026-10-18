{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      wl-kbptr
    ];

    xdg.configFile."wl-kbptr/config".text = ''
      [mode_tile]
      label_symbols=abcdefghijklmnopqrstuvwxyz.,'
    '';
  };
}
