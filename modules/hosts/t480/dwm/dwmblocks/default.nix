{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.dwmblocks.override {
          conf = ''
            static const Block blocks[] = {
              {"", "status-audio", 10, 0},

              {"", "status-network", 10, 0},

              {"", "status-battery", 60, 0},

              {"", "free -h | awk '/^Mem/ { printf \"%s/%s RAM\\n\", $3, $2 }' | sed 's/i//g'", 30, 0},

              {"", "status-cpu", 10, 0},

              {"", "status-weather", 600, 0},

              {"", "date '+%a %d %b %Y %H:%M:%S %Z'", 1, 0},
            };

            static char delim[] = " | ";
            static unsigned int delimLen = 5;
          '';
        })
      ];
    };
}
