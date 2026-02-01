{
  flake.modules = {
    nixos.base =
      { pkgs, ... }:
      {
        security.pam.services.login.gnupg.enable = true;

        programs.gnupg.agent = {
          enable = true;
          enableSSHSupport = true;

          pinentryPackage = pkgs.pinentry-qt;
        };
      };

    homeManager.base.home.file.".gnupg/gpg-agent.conf".text = ''
      allow-preset-passphrase
      enable-ssh-support
    '';
  };
}
