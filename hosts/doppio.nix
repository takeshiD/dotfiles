{ lib, ... }:
{
  imports = [
    ../profiles/base.nix
    ../profiles/desktop.nix
    ../profiles/dev-full.nix
    ../profiles/agents-full.nix
    # ../home/gui.nix
  ];
  # .#local がこのファイルを土台にして上書きするため mkDefault にしている
  home.username = lib.mkDefault "tkcd";
  home.homeDirectory = lib.mkDefault "/home/tkcd";
  dconf.settings = {
    "org/gnome/desktop/input-sources" = {
      xkb-options = [ "ctrl:nocaps" ];
    };
  };
  dotfiles.t3code.enable = lib.mkDefault false;
  news.display = "silent";
}
