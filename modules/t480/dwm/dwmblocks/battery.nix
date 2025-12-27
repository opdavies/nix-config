{
  flake.modules.homeManager.dwm =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.writeShellApplication {
          name = "status-battery";

          runtimeInputs = with pkgs; [ gawk ];

          text = ''
            percentage=$(battery | grep "percentage:" | awk '{ print $2 }')

            test "$percentage" == "100%" && exit 0

            printf "%s %s" \
              "$(battery | awk '/state:/ { print ($2 == "charging" ? "CHG" : "BAT") }')" \
              "$percentage"
          '';
        })
      ];
    };
}
