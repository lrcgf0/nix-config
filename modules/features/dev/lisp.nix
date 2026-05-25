{
  flake.modules.homeManager.dev = 
  { pkgs, ... }: {
    homePackages = with pkgs; [
      sbcl
    ];
  };
}
