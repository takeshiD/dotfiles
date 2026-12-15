# どの環境にも入れる最小構成。
# neovim・tmux・starship とその設定、git 関連、direnv だけを導入する。
# 言語ごとの処理系や LSP は各リポジトリの devShell (flake.nix + direnv) に任せる。
{
  config,
  lib,
  pkgs,
  ...
}:
let
  dotfilesPath = config.dotfiles.path;
in
{
  nixpkgs.config.allowUnfree = true;
  imports = [
    ../home/cli.nix
    ../home/common-files.nix
  ];
  programs = {
    home-manager.enable = true;
    direnv = {
      enable = true;
      enableBashIntegration = true;
      nix-direnv.enable = true;
    };
  };
  home.stateVersion = "26.11";
  cli = {
    enableCore = lib.mkDefault true;
    enableEssential = lib.mkDefault true;
    enableGit = lib.mkDefault true;
  };
  home.sessionVariables = {
    EDITOR = lib.getExe pkgs.neovim;
    SUDO_EDITOR = lib.getExe pkgs.neovim;
    DEFAULT_SHELL = "bash";
    GH_CONFIG_DIR = "$HOME/.config/gh/";
  };
  home.activation = {
    gitConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      ${pkgs.git}/bin/git config --global include.path "${dotfilesPath}/config/git/gitconfig_shared"
    '';
    tpmGitClone = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      if [ ! -d "${config.home.homeDirectory}/.tmux/plugins/tpm" ]; then
        ${pkgs.git}/bin/git clone https://github.com/tmux-plugins/tpm "${config.home.homeDirectory}/.tmux/plugins/tpm"
      fi
    '';
  };
}
