{
  flake.modules.homeManager.gui =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.dwmblocks.override {
          conf = ''
            static const Block blocks[] = {
              {"", "status-audio", 10, 0},

              {"", "status-battery", 60, 0},

              {"Mem: ", "free -h | awk '/^Mem/ { print $3\"/\"$2 }' | sed s/i//g", 30, 0},

              {"", "date '+%x %R'", 30, 0},
            };

            static char delim[] = " | ";
            static unsigned int delimLen = 5;
          '';
        })
      ];
    };
}
