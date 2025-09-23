{ pkgs }:

pkgs.writeShellApplication {
  name = "create-script";

  text = ''
    cat > "$1" << EOF
    #!/usr/bin/env bash

    set -euo pipefail


    EOF

    chmod +x "$1"

    $EDITOR "$1";
  '';
}
