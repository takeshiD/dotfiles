# 最小限の AI エージェント環境: Claude Code・T3 Code・共有スキル。
{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ../home/agent-skills.nix
  ];
  options.dotfiles.t3code.enable = lib.mkEnableOption "T3 Code" // {
    default = true;
  };
  config.home.packages =
    with inputs.llm-agents.packages.${pkgs.system};
    [
      claude-code
      rtk
    ]
    ++ lib.optionals config.dotfiles.t3code.enable [ t3code ];
}
