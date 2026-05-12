{ self, config, ... }: {

  flake.modules.nixos."hosts/baunaa" = {
    imports = with config.flake.modules.nixos;
    [
      base
      desktop
    ]

    ++ [
      {
	home-manager.users.baunaa.imports =
	  with config.flake.modules.homeManager;
	  [
	    base
	    shell
	    editors
	    desktop
	  ];
      }
    ];
  };
}     
