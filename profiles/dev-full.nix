# 手元の開発機向け。全言語の処理系・LSP と雑多な道具をホームに常駐させる。
# 個別の言語は cli.enableXxx をホスト側で上書きして切り替える。
{
  inputs,
  lib,
  pkgs,
  ...
}:
let
  fromInput = input: names: map (name: inputs.${input}.packages.${pkgs.system}.${name}) names;
in
{
  imports = [
    inputs.nix-index-database.homeModules.nix-index
  ];
  programs = {
    nix-index = {
      enable = true;
      enableBashIntegration = true;
    };
    nix-index-database.comma = {
      enable = true;
    };
  };
  cli = {
    enableContainer = lib.mkDefault true;
    enableMisc = lib.mkDefault true;
    enableRust = lib.mkDefault true;
    enablePython = lib.mkDefault true;
    enableGo = lib.mkDefault true;
    enableNodejs = lib.mkDefault true;
    enableLua = lib.mkDefault true;
    enableNix = lib.mkDefault true;
    enableLsp = lib.mkDefault true;
  };
  home.packages =
    fromInput "tmux-deck" [ "tmux-deck" ]
    ++ fromInput "markdown-peek" [ "markdown-peek" ]
    ++ fromInput "pcx" [ "pcx" ]
    ++ fromInput "gfm-preview" [ "gh-gfm-preview" ]
    ++ fromInput "ob-fish" [ "ob-fish-completion" ]
    ++ fromInput "shuck" [ "shuck" ]
    ++ fromInput "linear-cli" [ "linear" ];
    # ++ fromInput "nix-vite-plus" [ "vp" ];
  home.sessionVariables = {
    PNPM_HOME = "$HOME/.local/share/pnpm";
  };
  home.sessionPath = [
    "$HOME/.cargo/bin"
    "$HOME/.local/share/pnpm"
  ];
}
