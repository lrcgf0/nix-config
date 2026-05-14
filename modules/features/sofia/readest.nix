{
  flake.modules.homeManager.sofia = 
    { pkgs, ... }: {
      home.packages = [ pkgs.readest ];
    };
}
