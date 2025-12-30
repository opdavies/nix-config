{
  flake.modules.homeManager.base.programs.zsh.zsh-abbr.globalAbbreviations = {
    A1 = "| awk '{print $1}'";
    C = "| xclip -sel clip";
    Fj = "| jq .";
    Fy = "| yq .";
    G = "| grep";
    GH = "| grep HTTP";
    Gi = "| grep -i";
    H = "| head";
    H2 = "| head -n 20";
    L = "| less";
    V = "| nvim -";
    X = "| xargs -I1";
    nv = "--no-verify";
    sot = "source .tmux";
    soz = "source ~/.config/zsh/.zshrc";
  };
}
