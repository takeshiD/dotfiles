# 画面のある機械向け: 日本語入力 (fcitx5 + mozc) とキーボード設定。
# GUI アプリ本体 (home/gui.nix) は入れる機械が限られるためホスト側で読み込む。
{ pkgs, ... }:
{
  home.keyboard = {
    layout = "us";
    variant = "";
    options = [ "ctrl:nocaps" ];
  };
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
}
