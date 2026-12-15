{ lib, ... }:
{
  options.cli = {
    enableCore = lib.mkEnableOption "core";
    enableEssential = lib.mkEnableOption "essential everyday tools required by the shell, tmux and neovim settings";
    enableNvimBuild = lib.mkEnableOption "C toolchain for building neovim plugins and tree-sitter parsers on machines without a system compiler";
    enableGit = lib.mkEnableOption "git";
    enableContainer = lib.mkEnableOption "container";
    enableMisc = lib.mkEnableOption "misc";
    enableWsl = lib.mkEnableOption "wsl";
    enableGcc = lib.mkEnableOption "gcc";
    enableClang = lib.mkEnableOption "clang";
    enableRust = lib.mkEnableOption "rust";
    enablePython = lib.mkEnableOption "python";
    enableGo = lib.mkEnableOption "golang";
    enableNodejs = lib.mkEnableOption "nodejs";
    enableHaskell = lib.mkEnableOption "haskell";
    enableLua = lib.mkEnableOption "lua";
    enableNix = lib.mkEnableOption "nix";
    enableLsp = lib.mkEnableOption "lsp";
  };
}
