{
  nixpkgs.allowedUnfreePackages = [
    "zsh-abbr"
  ];

  flake.homeModules.base.programs.zsh.zsh-abbr.abbreviations = {
    alb = "apply local build";
    als = "apply local switch";
    alt = "apply local test";

    b = "build";

    ci = "composer install";
    cl = "clear";
    cr = "composer require";
    crd = "composer require drupal/%";
    cs = "create-script";
    cu = "composer update";
    cul = "composer update --lock";
    cw = "composer why";
    cwn = "composer why-not";
    cx = "chmod +x";

    d = "dev";
    dce = "drush config:export -y";
    dci = "drush config:import -y";
    dcr = "drush cache:rebuild";
    dea = "direnv allow";
    dee = "direnv edit";
    den = "drush pm:enable -y";
    derl = "direnv reload";
    derv = "direnv revoke";
    deu = "drush pm:uninstall";
    dscr = "drush php:script";
    duli = "drush uli";
    dulil = "drush uli -l";
    dup = "drush updatedb -y";

    evl = "export-video-list";

    f = "find .";
    fd = "find . -type d";
    fdn = "find . -type d -name";
    ff = "find . -type f";
    ffn = "find . -type f -name";

    "ga." = "git add .";
    "gan." = "git add --intent-to-add .";
    "gap." = "git add --patch .";
    "gcp." = "git commit --patch .";
    "gs." = "git status .";
    g = "git";
    ga = "git add";
    gan = "git add --intent-to-add";
    gap = "git add --patch";
    gb = "git branch";
    gba = "git branch --all";
    gbl = "git blame";
    gc = "git commit";
    gca = "git commit --all";
    gcam = "git commit --amend";
    gcamn = "git commit --amend --no-edit";
    gcamp = "git commit --amend --patch";
    gcampn = "git commit --amend --patch --no-edit";
    gci = "git commit --interactive";
    gcl = "git clone";
    gcn = "git commit --no-verify";
    gco = "git checkout";
    gcp = "git commit --patch";
    gcob = "git checkout -b";
    gd = "git diff";
    gds = "git diff --staged";
    gf = "git fetch";
    gfa = "git fetch --all";
    gl = "git log";
    glS = "git log -S";
    glg = "git log --grep";
    glo = "git log --oneline";
    gloS = "git log --oneline -S";
    glog = "git log --oneline --grep";
    glos = "git log --oneline --stat";
    glosp = "git log --oneline --stat --patch";
    gls = "git log -s";
    gm = "git merge";
    gmf = "git merge --ff";
    gmnf = "git merge --no-ff";
    gp = "git push";
    gpa = "git push acquia";
    gpam = "git push acquia main";
    gpap = "git push acquia HEAD:production";
    gpf = "git push --force-with-lease";
    gpF = "git push --force";
    gpfo = "git push --force-with-lease origin";
    gpl = "git pull";
    gplr = "git pull --rebase";
    gpo = "git push origin";
    gpom = "git push origin main";
    gpt = "git push --tags";
    gr = "git rebase";
    gra = "git rebase --abort";
    grc = "git rebase --continue";
    grev = "git revert";
    gri = "git rebase -i";
    grix = "git rebase -i -x";
    gru = "git-repo-updater";
    gs = "git status";
    gsh = "git show";
    gst = "git stash";
    gstp = "git stash pop";
    gt = "git tag";
    gw = "git worktree";
    gwa = "git worktree add";
    gwl = "git worktree list";
    gwp = "git worktree prune";
    gwr = "git worktree remove";

    hb = "hugo build";
    hbm = "hugo build --minify";
    hs = "hugo serve";

    mnf = "man fzf";
    mnt = "man tmux";

    nah = "git reset --hard; git clean -fd";
    nb = "nix build";
    nd = "nix develop";
    ndp = "nix develop path://$PWD";
    nf = "nix flake";
    nfc = "nix flake check";
    nfl = "nix flake lock";
    nfs = "nix flake show";
    nfu = "nix flake update";
    nr = "nix run";
    nrn = "nix run nixpkgs#%";
    nrp = "nix run path://$PWD";
    ns = "nix-shell";
    nsn = "nix shell nixpkgs#%";
    nsp = "nix-shell -p";

    "otc." = "opd tmux connect .";
    o = "opd";
    ot = "opd tmux";
    otc = "opd tmux connect";
    otl = "opd tmux list";

    rmr = "rm -fr";
    rst = "rst2pdf";

    sg = "sculpin generate";
    sge = "sculpin generate --env";
    sgs = "sculpin generate --server";
    sgsp = "sculpin generate --server --port";
    sgsw = "sculpin generate --server --watch";
    sgswp = "sculpin generate --server --watch --port";

    ta = "tmux attach";
    tat = "tmux attach -t";
    ti = "timer";
    tk = "tmux kill-session";
    tka = "tmux kill-server";
    tkt = "tmux kill-session -t";
    tl = "tmux list-sessions";

    "v." = "nvim .";
    v = "nvim +Files";
    vc = "nvim composer.json";
    vf = "nvim flake.nix";
    vp = "nvim package.json";

    wip = "git commit --all --message wip --no-verify";

    yt = "yt-dlp";
  };
}
