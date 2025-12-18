{ inputs, ... }:

{
  additions =
    final: prev:
    import ../packages {
      inherit inputs prev;

      pkgs = final;
    };

  modifications = final: prev: {
    dwm = import ./mods/dwm { inherit inputs prev; };
    st = import ./mods/st { inherit inputs prev; };
  };

  stable-packages = final: _prev: {
    nixpkgs-2411 = import inputs.nixpkgs-2411 {
      system = final.system;
    };

    stable = import inputs.nixpkgs-stable {
      system = final.system;
    };
  };
}
