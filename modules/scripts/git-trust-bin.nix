let
  name = "git-trust-bin";
in
{
  perSystem =
    { pkgs, ... }:
    {
      packages.${name} = pkgs.writeShellApplication {
        inherit name;

        runtimeInputs = with pkgs; [ coreutils ];

        text = ''
          # mkdir .git/safe in the root of repositories you trust.
          mkdir -p .git/safe
        '';
      };
    };
}
