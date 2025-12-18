''
  autoload -Uz colors vcs_info && colors
  setopt prompt_subst

  prompt_color() { [[ -n $1 ]] && print "%{$fg_bold[$2]%}$1%{$reset_color%}"; }

  prompt_blue() { print "$(prompt_color "$1" blue)" }
  prompt_cyan() { print "$(prompt_color "$1" cyan)" }
  prompt_green() { print "$(prompt_color "$1" green)" }
  prompt_grey() { print "$(prompt_color "$1" grey)" }
  prompt_magenta() { print "$(prompt_color "$1" magenta)" }
  prompt_red() { print "$(prompt_color "$1" red)" }
  prompt_yellow() { print "$(prompt_color "$1" yellow)" }

  prompt_shortened_path() { print "$(prompt_blue "%2~")"; }

  LAST_DIR=""

  update_versions() {
    [[ "$PWD" != "$LAST_DIR" ]] || return

    LAST_DIR="$PWD"

    GO_VERSION=""
    NODE_VERSION=""
    PHP_VERSION=""
    TAILWIND_VERSION=""

    if show_node; then
      NODE_VERSION="$(node --version 2>/dev/null | sed 's/^v//;s/\..*//')"
    fi

    if show_go; then
      GO_VERSION="$(go version 2>/dev/null | awk '{print $3}' | sed 's/^go//')"
    fi

    if show_php && command -v php >/dev/null; then
      PHP_VERSION="$(php -r 'echo phpversion();')"
    fi

    if show_tailwind && command -v tailwindcss >/dev/null 2>&1; then
      TAILWIND_VERSION="$(tailwindcss --help 2>/dev/null | awk 'NF {print $2; exit}' | sed 's/^v//')"
    fi
  }

  show_go() { [[ -f go.mod ]]; }
  show_node() { [[ -f package.json || -d node_modules ]]; }
  show_php() { [[ -f composer.json || -n *.php(#q) ]]; }
  show_tailwind() { [[ -f tailwind.config.js || -f tailwind.config.ts || -f assets/tailwind.config.ts ]]; }

  zstyle ':vcs_info:*' enable git
  zstyle ':vcs_info:git*' formats $(prompt_green "%b")
  zstyle ':vcs_info:git*' actionformats $(prompt_red "%b|%a")

  prompt_git_last_commit() {
    sha="$(git rev-parse --short HEAD 2> /dev/null)"

    [[ -n $sha ]] && printf " [%s]" "%{$fg_bold[yellow]%}$sha%{$reset_color%}"
  }

  prompt_git_status() {
    local git_status="$(git status .)"

    if print "$git_status" | grep -qF "Changes not staged"; then
      print "changed"
    elif print "$git_status" | grep -qF "Changes to be committed"; then
      print "staged"
    elif print "$git_status" | grep -qF "Untracked files"; then
      print "untracked"
    else
      print "unchanged"
    fi
  }

  prompt_git_status_symbol() {
    case $(prompt_git_status) in
      changed|staged|untracked) prompt_red " (*)";;
    esac
  }

  build_prompt() {
    GO_VERSION="''${GO_VERSION%.*}"
    NODE_VERSION="''${NODE_VERSION%.*}"
    PHP_VERSION="''${PHP_VERSION%.*}"
    TAILWIND_VERSION="''${TAILWIND_VERSION%.*}"

    local parts=()

    parts+=("$(prompt_blue "%2~")")
    [[ -n $PHP_VERSION ]] && parts+=("$(prompt_magenta "php-$PHP_VERSION")")
    [[ -n $NODE_VERSION ]] && parts+=("$(prompt_magenta "node-$NODE_VERSION")")
    [[ -n $TAILWIND_VERSION ]] && parts+=("$(prompt_magenta "tailwind-$TAILWIND_VERSION")")
    [[ -n $GO_VERSION ]] && parts+=("$(prompt_magenta "go-$GO_VERSION")")
    [[ -n $IN_NIX_SHELL ]] && parts+=("$(prompt_cyan "nix-shell")")
    [[ -n $vcs_info_msg_0_ ]] && parts+=("$vcs_info_msg_0_$(prompt_git_last_commit)$(prompt_git_status_symbol)")

    (IFS=" "; printf "%s" "''${parts[*]}")

    printf " $ "
  }

  precmd() {
    vcs_info
    update_versions

    PROMPT="$(build_prompt)"
  }
''
