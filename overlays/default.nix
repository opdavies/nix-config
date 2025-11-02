{ inputs, ... }:

{
  additions =
    final: prev:
    import ../packages {
      inherit inputs prev;

      pkgs = final;
    };

  modifications = final: prev: {
    dwm = import ./mods/dwm { inherit prev; };
    st = import ./mods/st { inherit prev; };
  };

  stable-packages = final: _prev: {
    stable = import inputs.nixpkgs-stable {
      system = final.system;
    };
  };
}
