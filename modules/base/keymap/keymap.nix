{
  flake.modules.nixos.base = {
    services.xserver.xkb = {
      layout = "us";
      variant = "dvorak";
      options = "caps:backspace";
    };
  
    console.useXkbConfig = true;
  };
}
