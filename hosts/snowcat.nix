{ ... }:
{
  imports = [
    ../profiles/base.nix
    ../profiles/desktop.nix
    ../profiles/dev-full.nix
    ../profiles/agents-full.nix
    ../home/paseo.nix
    ../home/t3code.nix
    ../home/gui.nix
  ];
  home.username = "tkcd";
  home.homeDirectory = "/home/tkcd";
  cli.enableClang = true;
}
