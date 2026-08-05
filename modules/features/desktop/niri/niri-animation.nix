/*
Title: glide
Authors: Justin Garza <JGarza9788@gmail.com>
Desc: a softer Apple-like glide preset for niri.
Demo: ./demos/glide.gif
Notes:
- Smooth, polished, low-bounce motion.
- Open is slightly more luxurious than close.
- Uses custom shaders where niri supports them.
*/

{
  flake.modules.homeManager.desktop = {
    programs.niri.settings = {
      animations = {
        slowdown = 1.5;

        window-open = {
          kind.easing = {
            duration-ms = 200;
            curve = "cubic-bezier";
            curve-args = [ 0.22 1.0 0.36 1.0 ];
          };

          custom-shader = builtins.readFile ./shaders/window-open.glsl;
        };

        window-close = {
          kind.easing = {
            duration-ms = 180;
            curve = "cubic-bezier";
            curve-args = [ 0.32 0.0 0.67 0.0 ];
          };
         
          custom-shader = builtins.readFile ./shaders/window-close.glsl;
        };

        window-resize = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 720;
            epsilon = 0.0001;
          };

          custom-shader = builtins.readFile ./shaders/window-resize.glsl;
        };

        workspace-switch = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 760;
            epsilon = 0.0001;
          };
        };

        horizontal-view-movement = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 640;
            epsilon = 0.0001;
          };
        };

        window-movement = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 700;
            epsilon = 0.0001;
          };
        };

        config-notification-open-close = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 820;
            epsilon = 0.001;
          };
        };

        exit-confirmation-open-close = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 560;
            epsilon = 0.01;
          };
        };

        screenshot-ui-open = {
          kind.easing = {
            duration-ms = 220;
            curve = "cubic-bezier";
            curve-args = [ 0.22 1.0 0.36 1.0 ];
          };
        };

        overview-open-close = {
          kind.spring = {
            damping-ratio = 1.0;
            stiffness = 620;
            epsilon = 0.0001;
          };
        };
      };
    };
  };
}
