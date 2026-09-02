{
  flake.modules.homeManager.sofia = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      stellarium
    ]; 
  };
}
