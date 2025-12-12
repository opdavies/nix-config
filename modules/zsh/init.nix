{ lib, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      programs.zsh.initContent = ''
        ${import ./_prompt.nix}

        # Completions
        source <(z completion zsh)

        background() {
          for ((i=2;i<=$#;i++)); do
            ''${@[1]} ''${@[$i]} &> /dev/null &
          done
        }

        # suffix
        alias -s gz="tar -tf"
        alias -s {html,HTML}="background zsh"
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

        git-status() {
          clear
          git status .
          zle reset-prompt
        }
        zle -N git-status

        start-tmux_() { start-tmux }
        zle -N start-tmux_

        clear-tree-2() {
          clear
          ${lib.getExe pkgs.tree} -L 2
          zle reset-prompt
        }
        zle -N clear-tree-2

        clear-tree-3() {
          clear
          ${lib.getExe pkgs.tree} -L 3
          zle reset-prompt
        }
        zle -N clear-tree-3

        clear-ls-all() {
          clear
          ls -lah
          zle reset-prompt
        }
        zle -N clear-ls-all

        bindkey ^g git-status
        bindkey ^f start-tmux_
        bindkey ^h clear-tree-2
        bindkey ^j clear-tree-3
        bindkey ^k clear-ls-all

        # TODO: re-add this.
        # bindkey -s ^u "open-repo-url\n"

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
