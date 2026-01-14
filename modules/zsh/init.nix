{ lib, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      programs.zsh.initContent = ''
        # Completions
        source <(opd completion zsh)

        background() {
          for ((i=2;i<=$#;i++)); do
            ''${@[1]} ''${@[$i]} &> /dev/null &
          done
        }

        # suffix
        alias -s gz="tar -tf"
        alias -s {html,HTML}="background firefox"
        alias -s {jpg,JPG,png,PNG}="background okular"
        alias -s {pdf,PDF}="background okular"
        alias -s {zip,ZIP}="unzip -l"

        # No arguments: runs `composer install`.
        # With arguments: acts like `composer`.
        c() {
          if [[ $# -gt 0 ]]; then
            composer "$@"
          else
            composer validate --strict
            composer install
          fi

          compdef c=composer
        }

        # No arguments: runs `git status`.
        # With arguments: acts like `git`.
        g() {
          if [[ $# -gt 0 ]]; then
            ${lib.getExe pkgs.git} "$@"
          else
            ${lib.getExe pkgs.git} status . -sb
          fi

          compdef g=git
        }

        git() {
          case "$1" in
            root)
              shift

              local ROOT="$(${pkgs.git}/bin/git rev-parse --show-toplevel 2> /dev/null || echo -n .)"

              if [[ $# == 0 ]]; then
                cd "''${ROOT}"
              else
                (cd "''${ROOT}" && eval "''${@}")
              fi
              ;;

            *)
              ${pkgs.git}/bin/git "''${@}"
              ;;
          esac
        }

        mbsync() {
          ${pkgs.isync}/bin/mbsync --config "${config.xdg.configHome}/isync/mbsyncrc" "''${@}"
        }

        weather() {
          curl "https://wttr.in/''$1"
        }

        yt-dlp() {
          command yt-dlp --paths ~/Videos "$@"
        }

        bindkey -s ^f "start-tmux\n"
        bindkey -s ^u "open-repo-url\n"

        setopt auto_cd
        setopt auto_pushd
        setopt pushd_ignore_dups
        setopt pushdminus

        autoload -U edit-command-line
        bindkey '^x^e' edit-command-line
        bindkey '^xe' edit-command-line
        zle -N edit-command-line
      '';
    };
}
