{
  description = "NixOS & Home Manager configuration";
  nixConfig = {
    extra-substituters = [
      "https://cache.numtide.com"
      "https://ros.cachix.org"
      "https://takeshid.cachix.org"
    ];
    extra-trusted-public-keys = [
      "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      "ros.cachix.org-1:dSyZxI8geDCJrwgvCOHDoAfOm5sV1wCPjBkKL+38Rvo="
      "takeshid.cachix.org-1:2GsGTUZ3djVzbGzXgeia+SRV1ZJYOXySHyNfBPsEjRA="
    ];
  };
  inputs = {
    # NixOS 用
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    # home-manager 用
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    # my tools
    obsidian-ai-workflow.url = "git+ssh://git@github.com/takeshiD/obsidian-ai-workflow.git?ref=main";
    tmux-deck.url = "github:takeshid/tmux-deck";
    markdown-peek.url = "github:takeshid/markdown-peek/v0.1.9";
    pcx.url = "github:takeshid/pcx";
    ioskeley-mono-jp.url = "github:takeshid/IoskeleyMonoJP";
    # thirdparty
    agent-skills = {
      url = "github:Kyure-A/agent-skills-nix";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    mattpocock-skills = {
      url = "github:mattpocock/skills";
      flake = false;
    };
    mattpocock-skills-legacy = {
      # Last revision before resolving-merge-conflicts was removed upstream.
      url = "github:mattpocock/skills/153fc1b93de6584562765cdce299324e1ff9e661";
      flake = false;
    };
    vercel-skills = {
      url = "github:vercel-labs/skills";
      flake = false;
    };
    ui-skills = {
      url = "github:ibelick/skills";
      flake = false;
    };
    tui-design-skills = {
      url = "github:gfargo/tui-design-skill";
      flake = false;
    };
    ui-ux-pro-max-skills = {
      url = "github:nextlevelbuilder/ui-ux-pro-max-skill";
      flake = false;
    };
    kenshu-loop = {
      url = "github:takeshid/kenshu-loop";
      flake = false;
    };
    cloudflare-skills = {
      url = "github:cloudflare/skills";
      flake = false;
    };
    drawio-skills = {
      url = "github:jgraph/drawio-mcp";
      flake = false;
    };
    impeccable-skills = {
      url = "github:pbakaus/impeccable";
      flake = false;
    };
    unslop-skills = {
      url = "github:heydamir/unslop";
      flake = false;
    };
    linear-cli.url = "github:schpet/linear-cli";
    nixos-wsl.url = "github:nix-community/NixOS-WSL";
    gfm-preview.url = "github:thiagokokada/gh-gfm-preview";
    llm-agents.url = "github:numtide/llm-agents.nix";
    ob-fish.url = "github:takeshid/ob.fish";
    shuck.url = "github:takeshid/shuck?ref=feat/build-nix";
    nix-index-database.url = "github:nix-community/nix-index-database";
    nix-index-database.inputs.nixpkgs.follows = "nixpkgs-unstable";
    nix-vite-plus.url = "github:x-ryoppippi/nix-vite-plus";
  };
  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs-unstable.legacyPackages.${system};
      # For local user
      requireEnv =
        name:
        let
          value = builtins.getEnv name;
        in
        if value == "" then throw "Not found `${name}`. Please execute again with `--impure`." else value;
      mkHome =
        modules:
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          inherit modules;
          extraSpecialArgs = {
            inherit inputs;
          };
        };
      mkLocal =
        modules:
        mkHome (
          modules
          ++ [
            {
              home.username = requireEnv "USER";
              home.homeDirectory = requireEnv "HOME";
              dotfiles.enableLocalOverrides = true;
            }
          ]
        );
      # 画面も管理者権限もないサーバーを想定した追加設定
      serverModule = {
        # システムに C 言語処理系がなくても neovim の拡張を組み立てられるようにする
        cli.enableNvimBuild = true;
        news.display = "silent";
      };
    in
    {
      packages.${system} = {
        pi-subagents = pkgs.callPackage ./pkgs/pi-subagents { };
      };
      nixosConfigurations = {
        "snowcat" = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            inputs.obsidian-ai-workflow.nixosModules.default
            ./nixos/snowcat
          ];
          specialArgs = {
            inherit (inputs) ioskeley-mono-jp;
          };
        };
      };
      homeConfigurations = {
        "tkcd@snowcat" = mkHome [ ./hosts/snowcat.nix ];
        "tkcd@doppio" = mkHome [ ./hosts/doppio.nix ];
        # 利用者名やホスト名をこのリポジトリに残したくない環境向け。
        # 実行時の $USER / $HOME から解決するため --impure が必要。
        #   home-manager switch --flake .#local --impure
        # 手元の開発機と同じ全部入り
        "local" = mkLocal [ ./hosts/doppio.nix ];
        # サーバー向け: 最小構成 + Claude Code・T3 Code。言語の処理系は各リポジトリの devShell で用意する
        "server-agents" = mkLocal [
          ./profiles/base.nix
          ./profiles/agents.nix
          ./home/beszel-agent.nix
          serverModule
        ];
        # サーバー監視用: 最小構成 + Claude Code・T3 Code + beszel の管理画面。自分自身も監視対象にする
        "server-monitor" = mkLocal [
          ./profiles/base.nix
          ./profiles/agents.nix
          ./profiles/monitor.nix
          ./home/beszel-agent.nix
          serverModule
        ];
        # neovim・tmux・starship とその設定だけ
        "local-minimal" = mkLocal [
          ./profiles/base.nix
          serverModule
        ];
      };
    };
}
