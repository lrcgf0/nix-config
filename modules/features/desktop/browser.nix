{
  flake.modules.homeManager.desktop = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      ungoogled-chromium
    ];
  };
}
