{
  flake.modules.nixos.ai = {
    programs.appimage = {
      enable = true;
      binfmt = true;
    };
  };
}
