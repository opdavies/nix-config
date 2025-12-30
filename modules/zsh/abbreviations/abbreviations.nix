{
  nixpkgs.allowedUnfreePackages = [
    "zsh-abbr"
  ];

  flake.modules.homeManager.base.programs.zsh.zsh-abbr.abbreviations = {
    cl = "clear";
    cs = "create-script";
    daily = "run create-daily next";
    gru = "git-repo-updater";
    rst = "rst2pdf";
    ti = "timer";
    yt = "yt-dlp";

    evl = "export-video-list";
    vv = "cat ~/Documents/videos.json";

    f = "find .";
    fd = "find . -type d";
    fdn = "find . -type d -name";
    ff = "find . -type f";
    ffn = "find . -type f -name";

    "ga." = "git add .";
    "gan." = "git add --intent-to-add .";
    "gap." = "git add --patch .";
    g = "git";
    ga = "git add";
    gan = "git add --intent-to-add";
    gap = "git add --patch";
    gb = "git branch";
    gba = "git branch --all";
    gbl = "git blame";
    gc = "git commit";
    gca = "git commit --amend";
    gcan = "git commit --amend --no-edit";
    gcl = "git clone";
    gcn = "git commit --no-verify";
    gco = "git checkout";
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
    gsh = "git show";
    gst = "git stash";
    gstp = "git stash pop";
    gt = "git tag";

    hb = "hugo build";
    hbm = "hugo build --minify";
    hs = "hugo serve";

    # tmux
    ta = "tmux attach";
    tl = "tmux list-sessions";
    tk = "tmux kill-session";

    # Nix and direnv.
    dea = "direnv allow";
    dee = "direnv edit";
    nb = "nix build";
    nd = "nix develop";
    ndp = "nix develop path://$PWD";
    nf = "nix flake";
    nfc = "nix flake check";
    nfs = "nix flake show";
    nfu = "nix flake update";
    nr = "nix run";
    nrn = "nix run nixpkgs#%";
    nrp = "nix run path://$PWD";
    nsn = "nix shell nixpkgs#%";

    # run scripts.
    r = "./run";
    rb = "./run build";
    rpub = "./run publish";
    rs = "./run switch";
    rt = "./run test";

    nah = "git reset --hard; git clean -fd";
    wip = "git commit -m wip --no-verify";

    ci = "composer install";
    cr = "composer require";
    crd = "composer require drupal/%";
    cu = "composer update";
    cul = "composer update --lock";
    cw = "composer why";
    cwn = "composer why-not";

    d = "drush";
    dce = "drush config:export -y";
    dci = "drush config:import -y";
    dcr = "drush cache:rebuild";
    den = "drush pm:enable -y";
    deu = "drush pm:uninstall";
    dscr = "drush php:script";
    duli = "drush uli";
    dup = "drush updatedb -y";

    sg = "sculpin generate";
    sge = "sculpin generate --env";
    sgs = "sculpin generate --server";
    sgsp = "sculpin generate --server --port";
    sgsw = "sculpin generate --server --watch";
    sgswp = "sculpin generate --server --watch --port";

    mnf = "man fzf";
    mnt = "man tmux";

    "v." = "nvim .";
    v = "nvim";
    vc = "nvim composer.json";
    vf = "nvim flake.nix";
    vp = "nvim package.json";

    t = "start-tmux";
    zt = "z tmux";
    ztc = "z tmux connect";
    ztl = "z tmux list";
  };
}
