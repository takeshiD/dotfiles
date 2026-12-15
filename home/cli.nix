{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:
let
  corePkgs = with pkgs; [
    neovim
    nix-bash-completions
    starship
    tmux
  ];
  gitPkgs = with pkgs; [
    delta
    gh
    ghq
    git
    glab
    lazygit
    git-lfs
  ];
  cloudPkgs = with pkgs; [
    act
    awscli2
    lazydocker
    cloudflare-cli
  ];
  # シェル・tmux・neovim の設定が前提とする最小限の道具
  essentialPkgs = with pkgs; [
    bat
    fd
    fzf
    jq
    less
    lsd
    eza
    ripgrep
    tree-sitter
    unzip
    zip
    zoxide
    file
    coreutils
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
    zsh-abbr
  ];
  # neovim の拡張や tree-sitter の構文解析器を組み立てるための C 言語処理系
  nvimBuildPkgs = with pkgs; [
    gcc
    gnumake
  ];
  miscPkgs = with pkgs; [
    bat-extras.batman
    bottom
    btop
    cachix
    dig
    direnv
    doggo
    doxx
    duf
    dust
    figlet
    glow
    hexyl
    hyperfine
    imagemagick
    # openssh
    # openssl
    pandoc
    pgcli
    pkg-config
    procs
    rclone
    smem
    sysstat
    tokei
    vhs
    xleak
    zk
    imagemagick
    ansible
    mdbook
    google-cloud-sdk
    gws
    ookla-speedtest
    silicon
    lnav
    tshark
    ov
    mcap-cli
    gdrive3
    inotify-tools
    # bubblewrap
    taskwarrior3
    taskwarrior-tui
    python314Packages.bugwarrior
    mermaid-cli
    pdfcpu
    nix-search-tv
    television
    whois
    sqlite-interactive
    wireguard-tools
    squashfsTools
    squashfuse
  ];
  wslPkgs = with pkgs; [
    # wslu
    wl-clipboard
  ];
  gccPkgs = with pkgs; [
    gcc
    gnumake
    pkg-config
    cmake
    mold
    cmake-language-server
    automake
    autoconf
    libtool
  ];
  clangPkgs = with pkgs; [
    clang
    clang-tools
    # pkg-config
    gnumake
    cmake
    mold
    cmake-language-server
    automake
    autoconf
    libtool
  ];
  rustPkgs = with pkgs; [
    rustup
    cargo-nextest
    bacon
    cargo-deny
    cargo-edit
    cargo-expand
    sccache
    cargo-bloat
    cargo-binstall
  ];
  pythonPkgs = with pkgs; [
    uv
    python313Packages.python-lsp-server
    ruff
    mypy
    pyright
    ty
    zuban
    pyrefly
  ];
  goPkgs = with pkgs; [
    go
    gopls
    golangci-lint
    golangci-lint-langserver
    go-tools
  ];
  nodePkgs = with pkgs; [
    eslint
    biome
    pnpm
    nodejs
    bun
    typescript
    oxfmt
    oxlint
  ];
  haskellPkgs = with pkgs; [
    haskellPackages.ghcup
    haskellPackages.haskell-language-server
  ];
  luaPkgs = with pkgs; [
    lua-language-server
    stylua
    emmylua-ls
    emmylua-formatter
    emmylua-check
  ];
  nixPkgs = with pkgs; [
    # nil
    nixd
    nixfmt
  ];
  lspPkgs = with pkgs; [
    # astro-language-server
    bash-language-server
    shellcheck
    tailwindcss-language-server
    vscode-langservers-extracted
    markdown-oxide
    # mdx-language-server
    taplo
    tombi
    yaml-language-server
    cmake-language-server
    neocmakelsp
    lemminx
    clang-tools
  ];
in
{
  imports = [
    ../modules/cli-options.nix
  ];

  home.packages =
    lib.optionals config.cli.enableCore corePkgs
    ++ lib.optionals config.cli.enableEssential essentialPkgs
    ++ lib.optionals config.cli.enableNvimBuild nvimBuildPkgs
    ++ lib.optionals config.cli.enableGit gitPkgs
    ++ lib.optionals config.cli.enableContainer cloudPkgs
    ++ lib.optionals config.cli.enableMisc miscPkgs
    ++ lib.optionals config.cli.enableWsl wslPkgs
    ++ lib.optionals config.cli.enableGcc gccPkgs
    ++ lib.optionals config.cli.enableClang clangPkgs
    ++ lib.optionals config.cli.enableRust rustPkgs
    ++ lib.optionals config.cli.enablePython pythonPkgs
    ++ lib.optionals config.cli.enableGo goPkgs
    ++ lib.optionals config.cli.enableNodejs nodePkgs
    ++ lib.optionals config.cli.enableHaskell haskellPkgs
    ++ lib.optionals config.cli.enableLua luaPkgs
    ++ lib.optionals config.cli.enableNix nixPkgs
    ++ lib.optionals config.cli.enableLsp lspPkgs;
}
