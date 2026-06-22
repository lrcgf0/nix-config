{
  flake.modules.homeManager.ai = 
  { pkgs, ... }: {
    home.packages = with pkgs; [
      #open-webui
    ];
  };
}
