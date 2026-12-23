# 最小限の AI エージェント環境: Claude Code・T3 Code・共有スキル。
{ inputs, pkgs, ... }:
{
  imports = [
    ../home/agent-skills.nix
  ];
  home.packages = [
    inputs.llm-agents.packages.${pkgs.system}.claude-code
    inputs.llm-agents.packages.${pkgs.system}.t3code
    inputs.llm-agents.packages.${pkgs.system}.rtk
  ];
}
