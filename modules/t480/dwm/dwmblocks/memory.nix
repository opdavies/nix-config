{
  flake.modules.homeManager.dwm =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "status-ram";

          runtimeInputs = with pkgs; [
            coreutils
            gawk
            procps
          ];

          text = ''
            free | grep Mem | awk '{printf "RAM %.0f%%", ($3/$2) * 100}'
          '';
        })
      ];
    };
}
