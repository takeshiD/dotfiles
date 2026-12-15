# agents.nix に加えて、その他のエージェントと Pi の拡張を導入する。
{ inputs, pkgs, ... }:
{
  imports = [
    ./agents.nix
    ../home/pi.nix
  ];
  home.packages = with inputs.llm-agents.packages.${pkgs.system}; [
    codex
    pi
    dsh
    opencode2
  ];
  dotfiles.pi.enable = true;
}
