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

            state=$(battery | grep "state:" | awk '{print $2}')

            if [[ $state == "charging" ]]; then
              echo "CHG $percentage";
            else
              echo "BAT $percentage";
            fi
          '';
        })
      ];
    };
}
