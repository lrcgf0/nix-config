{
  flake.modules.homeManager.shell = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      bc
      libqalculate
    ];
  };
}
