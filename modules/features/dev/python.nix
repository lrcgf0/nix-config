{
  flake.modules.nixos.dev = 
  { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      python313Packages.pkgutil-resolve-name
    ];

    programs.nix-ld.enable = true;
    programs.nix-ld.libraries = with pkgs; [
      stdenv.cc.cc
     zlib
     glib
     libGL
     libX11
     libXi
     libXrender
     fontconfig
     freetype
     vulkan-loader
    ];
  };
}
