{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:
let
  dotfilesPath = "${config.home.homeDirectory}/dotfiles";
  llmAgentsPkgs = with inputs.llm-agents.packages.${pkgs.system}; [
    claude-code
    codex
    pi
    dsh
    opencode2
  ];
  tmuxDeckPkgs = with inputs.tmux-deck.packages.${pkgs.system}; [
    tmux-deck
  ];
  mdpeekPkgs = with inputs.markdown-peek.packages.${pkgs.system}; [
    markdown-peek
  ];
  pcxPkgs = with inputs.pcx.packages.${pkgs.system}; [
    pcx
  ];
  gfmPreviewPkgs = with inputs.gfm-preview.packages.${pkgs.system}; [
    gh-gfm-preview
  ];
  # baconlsPkgs = with inputs.bacon-ls.packages.${pkgs.system}; [
  #   bacon-ls
  # ];
  obfishPkgs = with inputs.ob-fish.packages.${pkgs.system}; [
    ob-fish-completion
  ];
  shuckPkgs = with inputs.shuck.packages.${pkgs.system}; [
    shuck
  ];
  linearCliPkgs = with inputs.linear-cli.packages.${pkgs.system}; [
    linear
  ];
in
{
  nixpkgs.config.allowUnfree = true;
  imports = [
    ../home/agent-skills.nix
    ../home/cli.nix
    ../home/common-files.nix
    ../home/pi.nix
    # ../home/gui.nix
  ];
  programs = {
    home-manager.enable = true;
    direnv = {
      enable = true;
      enableBashIntegration = true;
      nix-direnv.enable = true;
    };
    nix-index = {
      enable = true;
      enableBashIntegration = true;
    };
    nix-index-database.comma = {
      enable = true;
    };
  };
  # inherit dotfilesPath;
  cli = {
    enableCore = true;
    enableGit = true;
    enableContainer = true;
    enableMisc = true;
    enableWsl = false;
    enableGcc = false;
    enableClang = false;
    enableRust = true;
    enablePython = true;
    enableGo = true;
    enableNodejs = true;
    enableHaskell = false;
    enableLua = true;
    enableNix = true;
    enableLsp = true;
  };
  dotfiles = {
    # shell = "both";
    # enableCargoConfig = true;
    pi.enable = true;
  };
  home.username = lib.mkDefault "tkcd";
  home.homeDirectory = lib.mkDefault "/home/tkcd";
  home.stateVersion = "26.11";
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
      ];
      waylandFrontend = true;
      settings = {
        globalOptions = {
          Hotkey = {
            EnumerateWithTriggerKeys = true;
            EnumerateSkipFirst = false;
          };
          "Hotkey/TriggerKeys" = {
            "0" = "Control+space";
          };
          Behaviour = {
            ActiveByDefault = false;
          };
        };
        inputMethod = {
          "Groups/0" = {
            Name = "Default";
            "Default Layout" = "us";
            DefaultIM = "mozc";
          };
          "Groups/0/Items/0" = {
            Name = "keyboard-us";
            Layout = "";
          };
          "Groups/0/Items/1" = {
            Name = "mozc";
            Layout = "";
          };
          GroupOrder = {
            "0" = "Default";
          };
        };
      };
    };
  };
  home.packages =
    llmAgentsPkgs
    ++ tmuxDeckPkgs
    ++ gfmPreviewPkgs
    ++ obfishPkgs
    ++ mdpeekPkgs
    ++ pcxPkgs
    ++ shuckPkgs
    ++ linearCliPkgs;
  home.sessionVariables = {
    EDITOR = lib.getExe pkgs.neovim;
    SUDO_EDITOR = lib.getExe pkgs.neovim;
    DEFAULT_SHELL = "bash";
    PNPM_HOME = "$HOME/.local/share/pnpm";
    GH_CONFIG_DIR = "$HOME/.config/gh/";
  };
  home.sessionPath = [
    "$HOME/.cargo/bin"
    "$HOME/.local/share/pnpm"
  ];
  home.keyboard = {
    layout = "us";
    variant = "";
    options = [ "ctrl:nocaps" ];
  };
  dconf.settings = {
    "org/gnome/desktop/input-sources" = {
      xkb-options = [ "ctrl:nocaps" ];
    };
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
  news.display = "silent";
}
