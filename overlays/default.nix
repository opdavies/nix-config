{ inputs, ... }:

{
  additions =
    final: prev:
    import ../packages {
      inherit inputs prev;

      pkgs = final;
    };

  modifications = final: prev: { };

  stable-packages =
    final: _prev:
    let
      inherit (final.stdenv.hostPlatform) system;
    in
    {
      nixpkgs-2411 = import inputs.nixpkgs-2411 { inherit system; };

      stable = import inputs.nixpkgs-stable {
        inherit system;

        nixpkgs.config.allowUnfree = true;
      };
    };
}
