# beszel の計測側。監視されるサーバーで読み込む。
# 接続先と鍵は公開しないよう ~/.config/beszel/agent.env に置く:
#   HUB_URL=https://<server-monitor の機械名>.<tailnet 名>.ts.net:16990
#   KEY="ssh-ed25519 ..."
#   TOKEN=...
# home を複数の機械で共有する場合、TOKEN だけは agent-<機械名>.env に分けて置く。
{ pkgs, ... }:
{
  systemd.user.services.beszel-agent = {
    Unit = {
      Description = "Beszel monitoring agent";
      # 初期設定が済むまでは失敗させずに起動を見送る
      ConditionPathExists = "%h/.config/beszel/agent.env";
    };
    Service = {
      ExecStart = "${pkgs.beszel}/bin/beszel-agent";
      Environment = [
        # 識別情報が入るため、home を共有していても機械ごとに分ける (%H は機械名)
        "DATA_DIR=%S/beszel-agent/%H"
        # hub へは agent から接続する。予備の SSH 待ち受けは外に開けない
        "LISTEN=127.0.0.1:45876"
      ];
      # 後のファイルが優先される。先頭の - は、なくてもよいことを表す
      EnvironmentFile = [
        "%h/.config/beszel/agent.env"
        "-%h/.config/beszel/agent-%H.env"
      ];
      StateDirectory = "beszel-agent/%H";
      UMask = "0077";
      Restart = "on-failure";
      RestartSec = 10;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
