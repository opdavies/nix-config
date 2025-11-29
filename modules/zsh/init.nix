{ lib, ... }:

{
  flake.modules.homeManager.base =
    { config, pkgs, ... }:
    {
      programs.zsh.initContent = ''
        autoload -Uz colors && colors

        prompt_color() {
          [[ -n $1 ]] && print "%{$fg_bold[$2]%}$1%{$reset_color%}"
        }

        prompt_blue() { print "$(prompt_color "$1" blue)" }
        prompt_cyan() { print "$(prompt_color "$1" cyan)" }
        prompt_green() { print "$(prompt_color "$1" green)" }
        prompt_grey() { print "$(prompt_color "$1" grey)" }
        prompt_magenta() { print "$(prompt_color "$1" magenta)" }
        prompt_red() { print "$(prompt_color "$1" red)" }
        prompt_yellow() { print "$(prompt_color "$1" yellow)" }

        prompt_spaced() { [[ -n $1 ]] && print " $@" }

        prompt_shortened_path() {
          print "$(prompt_blue "%2~")"
        }

        prompt_go_version() {
          local version="$(go version | awk '{ print $3 }')" 2> /dev/null

          version="''${version%.*}"
          version="''${version#go}"

          [[ -n $version ]] && prompt_spaced "$(prompt_magenta "$version")"
        }

        prompt_node_version() {
          local version="$(node --version)" 2> /dev/null

          version="''${version#v}"
          version="''${version%.*}"

          [[ -n $version ]] && prompt_spaced "$(prompt_magenta "$version")"
        }

        prompt_php_version() {
          local version="$(php -r 'echo phpversion();')" 2> /dev/null

          version="''${version%.*}"

          [[ -n $version ]] && prompt_spaced "$(prompt_magenta "$version")"
        }

        autoload -Uz vcs_info

        zstyle ':vcs_info:*' enable git
        zstyle ':vcs_info:git*' actionformats $(prompt_red "%b|%a")
        zstyle ':vcs_info:git*' formats $(prompt_green "%b")

        prompt_git_branch() {
          local colored_branch_name="$vcs_info_msg_0_"

          prompt_spaced "$colored_branch_name"
        }

        prompt_full_git_status() {
          if [[ -n $vcs_info_msg_0_ ]]; then
            printf "%s" "$(prompt_git_branch)$(prompt_git_last_commit)"
          fi
        }

        prompt_git_last_commit() {
          sha="$(git rev-parse --short HEAD 2> /dev/null)"

          [[ -n $sha ]] && printf " [%s]" "%{$fg_bold[yellow]%}$sha%{$reset_color%}"
        }

        prompt_git_status() {
          local git_status="$(git status . --porcelain 2> /dev/null)"

          if [[ -n $git_status ]]; then
            if grep -qE '^[AMDR]' <<<"$git_status"; then
              print "staged"
            elif grep -qE '^\?\?' <<<"$git_status"; then
              print "untracked"
            else
              print "changed"
            fi
          else
            print "unchanged"
          fi
        }

        is_direnv() {
          local parent=$(readlink -f /proc/$$/exe 2>/dev/null)

          [[ $parent == *"/direnv"* ]]
        }


        is_nix_shell() {
          local parent=$(readlink -f /proc/$$/exe 2>/dev/null)

          [[ $parent == *"/nix-shell"* ]]
        }

        prompt_direnv() {
          if [[ -n $IN_NIX_SHELL ]]; then
            if command -v direnv >/dev/null; then
              local state=$(direnv status --json | jq -r ".state.loadedRC.allowed" 2>/dev/null)

              if [[ $state == "0" ]]; then
                if [[ -n $NIX_SHELL ]]; then
                  prompt_spaced "$(prompt_cyan "nix-shell")"
                else
                  prompt_spaced "$(prompt_cyan "direnv")"
                fi
                return
              fi
            fi
          fi
        }

        function precmd {
          vcs_info
        }

        prompt_git_status_symbol() {
          local letter

          case "$(prompt_git_status)" in
            changed) letter="$(prompt_red "*")";;
            staged) letter="$(prompt_yellow "S")";;
            untracked) letter="$(prompt_cyan "UT")";;
          esac

          [[ -n $letter ]] && prompt_spaced "$letter"
        }

        setopt prompt_subst

        build_prompt() {
          local parts=()

          parts+=("$(prompt_shortened_path)")
          # parts+=("$(prompt_php_version)")
          # parts+=("$(prompt_node_version)")
          # parts+=("$(prompt_go_version)")
          # parts+=("$(prompt_direnv)")
          parts+=("$(prompt_full_git_status)")

          (IFS=""; printf "%s" "''${parts[*]}")
          printf " $ "
        }

        PROMPT='$(build_prompt)'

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

        ttyper() {
          command ${pkgs.ttyper}/bin/ttyper --language english1000 --words 50 "''${@}"
        }

        watchexec() {
          ${lib.getExe pkgs.watchexec} --clear "$@"
        }

        weather() {
          curl "https://wttr.in/''$1"
        }

        yt-dlp() {
          command yt-dlp --paths ~/Videos "$@"
        }

        bindkey -s ^f "start-tmux\n"
        bindkey -s ^g "open-repo-url\n"
        bindkey -s ^v "nvim\n"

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
