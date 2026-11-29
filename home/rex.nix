{ inputs, ... }:

{
  imports = [ inputs.rex.homeManagerModules.default ];

  # Installs rex, the xterm-rex terminfo, and the SSH fallback.
  programs.rex.enable = true;

  # Personal server, run in a systemd user service.
  # Starts at login and stops at logout;
  services.rex.enable = true;

  # Required for the SSH fallback that programs.rex writes to ~/.ssh/config.
  programs.ssh.enable = true;
}
