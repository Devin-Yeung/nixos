{ pkgsNightly, ... }:
{
  programs.devenv = {
    enable = true;
    package = pkgsNightly.devenv;
  };
}
