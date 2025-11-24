{
  imports = [
    ./mealie.nix
    ./samba.nix
    ./uptime-kuma.nix
    ./vaultwarden.nix
  ];

  services = {
    postgresqlBackup.enable = true;
  };
}
