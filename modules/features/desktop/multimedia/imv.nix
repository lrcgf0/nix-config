{
  flake.modules.homeManager.desktop = {
    programs.imv = {
      enable = true;

      settings = {
        binds = {
	  "<Left>" = "pan 50 0";
	  "Right" = "pan -50 0";
	  "Up" = "pan 0 50";
	  "Down" = "pan 0 -50";

	  j = "next";
	  k = "prev";
	};
      };
    };
  };
}
