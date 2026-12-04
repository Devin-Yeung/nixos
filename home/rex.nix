{ inputs, ... }:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  # Installs rex, the xterm-rex terminfo, and the SSH fallback.
  programs.rex.enable = true;

  # Personal server, run in a systemd user service.
  # Starts at login and stops at logout;
  services.rex.enable = true;

  # Required for the SSH fallback that programs.rex writes to ~/.ssh/config.
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    # Previously injected by home-manager's default config; kept explicit.
    settings."*" = {
      ForwardAgent = false;
      AddKeysToAgent = "no";
      Compression = false;
      ServerAliveInterval = 0;
      ServerAliveCountMax = 3;
      HashKnownHosts = false;
      UserKnownHostsFile = "~/.ssh/known_hosts";
      ControlMaster = "no";
      ControlPath = "~/.ssh/master-%r@%n:%p";
      ControlPersist = "no";
    };
  };
}
