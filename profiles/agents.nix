# 最小限の AI エージェント環境: Claude Code・T3 Code・共有スキル。
{ inputs, pkgs, ... }:
{
  imports = [
    ../home/agent-skills.nix
  ];
  home.packages = [
    inputs.llm-agents.packages.${pkgs.system}.claude-code
    # コマンド出力を圧縮してトークン消費を抑える。導入後に `rtk init -g --agent claude --hook-only` でフックを登録する
    inputs.llm-agents.packages.${pkgs.system}.rtk
    pkgs.t3code
  ];
}
