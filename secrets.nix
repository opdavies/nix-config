let
  hosts = {
    home01 = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQD08rxo2Ycd+of+t18iKEsfVVu8RnDtNkYmHqlWOQGk83e6FMi9A3TsJdtECuVkRAJtyuZ6vwWxHZR0bnC0k7+dQwbIgYwwZ9RpIj6kYwoeaD+rnyyIPKIX+Xca7ygtNxZ9RvxoT4MBcxS5OGrcckyKka8XbaJycaqPo0xVjo9hEX6Hjf2eOSZrR7DT0omhwGkEoDA1A4r2NgzPruaJYpklDy2HUT/YDjvIMh625Q+RzeT6tNI5H+XWDwnek5dAVWH2Gb6xXeTV178u+lx9gD2eom6JtIcXAUJh+eU117odMC4mejmfDQQjotwdaRX9o9BEnu30F8/k7VSSjGjs/1QV87inRXlDancb2x5TiPCwacNFAuk3+CaQ7hXQtNAk1O5lL5tM8E6TXGcXnhANcoxK0Dizhw13fBf7oT3efZzH3+wKCVyQHUQ+S+6Y9SXCzl9Uia+9RUxfsgTRJDG6IAYek8xc76Ahn47J8cJkVej+WC5IhKKaMoIqdCAmtOFtaUOWvAIkZ2Vjo3d92Q/3Q6xNeLcc3B5EoCWAQZFTPkQx2KMhc5Ba+rIz+++fiDUFFptMVmyOujUmgl9zMqlBVcsrQJdtUkY19NrAWRnuBdwiNsj2GZk497aUd8IIPuEzPAbZuEb8dEkt28XxE083ASoc2GSG6tkat1IOUGvTICPUgw==";
    home02 = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDUdENIYMFFiWzqOylh6/IVa9GGMwCpxPldbbX3wUttaQZ71qy4yoVN069DSDjlg0zbyYPzcfrR1d+DKAlJWH4FCOHXAO/mZtweGYSP1OP3Gdk1P7l8WWBTQqop7SkOQ4IT/dYl6QI7M2Oix1cKJvKSog/d/tp0B2x28me/bcDNzqgz8UtC6Y+gClqbpUeoNZfieovUt0N8vt/Z2LLIeXfhTnWz/PHtQ/Nn8pL5uO6CFOETojSa1JOwCVwvPzmmG2j8t+SdQEGW5bU6dIHZecMrCPDoXid+saC6zhlSPeWwI9Oamy5WxRd2wa3AkKbMqQj91AAxsjdSO93qMhoKeVugoyncT/CD9+bAXbFInegsszUiJNJE6Ua0H8okGxhW/ptLPjvhQXJmAmWyF9gTeiAlENpqQ2Zo5XjaMbkopAXLAd3/dgt0t0K7IRbsMVlb09nQpLU65ADodofUJ2R7GU972IFyvLu8CBkGjVYrVIbbXRNgO4ZI4CN212W8dkB/uRkgrEfAyM4nkcho8CuwCBS5vObQS/DC0TAokHJMAR/7cCSjD4L2dUIkbwa2FOsSRJXW9mU6J/EmYTj9M3OOKlvOsCVBkiSNaH6KOtZk+NY059n9KWPNKeAdqg0bh42BZKueIj3fa2V0rWSuFcVdbG77NiUAIYb8qycfZMiFcRbV5Q==";
    nixedo = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILvtcGJnc94k6wCPfvK9oBvGey0WWVCR8IYSqg5vqage";
    t480 = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILvtcGJnc94k6wCPfvK9oBvGey0WWVCR8IYSqg5vqage";
  };

  users = {
    opdavies = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDkkbYaCD9NUIQT0NnsmlyfepwjxBYeiJSBCotOpdPTyc5inFAd29DiVw98j4skfaHdzjcqWmMFmDQWM6tGkK7eg8n0WuaABmsjdEbzTtfjHwM0tRDCIh5AtoT4IvoLhwLjEI2jKM05BGCQ2m5lS//AYJK1DjiV4UH+IjXHz6oy/3eFzQwANjxWS+mbR565p21yuAu1DKEyaGeVzT1xDhgzlnZG7Cys/rFgUYpIvYDHMOFxG6hsDB8vqyHiTXniniti5tdvGGYHgRGQcynRTU12aerrqHTIOefrElXJdf3/PA8FIY/Pd3MmZocY/vvQe0EVHXWrNtnHOF3MFQ1tFyfubKO51Dcp9KmzHnyBvO4CtvGVr/upSVWfo0I/EqkIqvCvBbdSIPeH9V5hAcyWENGF4Wf0/Yqtc0dBhfXJmPVBsC2ghZp9oERK+h5Xs7DpzkT0vtkN+wjgA5weIuG8e2UVNO29LWASzlychVqb7BVa6kNn5CyGwauyIGsYvAFnUjkyJpK8qleNM3VO5x9aw26IhSKlnSE9PAdX8p7PpdoWfxWRekKTc4h6iAe7pFOENvuokAvCNsE5LolR4VrYKXjA0m3nupDNWYexAWfR3lSeSlKd9nD3OENS0biJKayZHs11iDUTxm5u5gm/U60b4z0zDXjh1H/DI/pSCG6jjaXDpw==";
  };
in
{
  "secrets/cloudflare.age".publicKeys = [
    hosts.home01
    hosts.home02
    hosts.nixedo
    hosts.t480
  ]
  ++ [ users.opdavies ];

  "secrets/cloudflared-credentials.age".publicKeys = [
    hosts.nixedo
  ]
  ++ [ users.opdavies ];

  "secrets/cloudflared-credentials2.age".publicKeys = [
    hosts.home02
  ]
  ++ [ users.opdavies ];

  "secrets/forgejo-runner-token.age".publicKeys = [
    hosts.home02
  ]
  ++ [ users.opdavies ];

  "secrets/freshrss-password-file.age".publicKeys = [
    hosts.home01
  ]
  ++ [ users.opdavies ];

  "secrets/peertube-postgresql.age".publicKeys = [
    hosts.home02
  ]
  ++ [ users.opdavies ];

  "secrets/peertube-env.age".publicKeys = [
    hosts.home02
  ]
  ++ [ users.opdavies ];

  "secrets/tubearchivist-env.age".publicKeys = [
    hosts.nixedo
    hosts.t480
  ]
  ++ [ users.opdavies ];

  "secrets/vaultwarden-env.age".publicKeys = [ hosts.nixedo ] ++ [ users.opdavies ];

  "secrets/wifi.age".publicKeys = [ hosts.t480 ] ++ [ users.opdavies ];
}
