{
  flake.modules.homeManager.dev =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        create-script

        (pkgs.writeShellApplication {
          name = "create-drupal-module";

          runtimeInputs = with pkgs; [ coreutils ];

          text = import ./_create-drupal-module.nix;
        })

        (pkgs.writeShellApplication {
          name = "create-flake";

          runtimeInputs = with pkgs; [ coreutils ];

          text = import ./_create-flake.nix;
        })

        (pkgs.writeShellApplication {
          name = "create-fractal-component";

          runtimeInputs = with pkgs; [ coreutils ];

          text = import ./_create-fractal-component.nix;
        })

        (pkgs.writeShellApplication {
          name = "create-go-package";

          runtimeInputs = with pkgs; [ coreutils ];

          text = import ./_create-go-package.nix;
        })
      ];
    };
}
