# beszel の計測側。監視されるサーバーで読み込む。
# 接続先と鍵は公開しないよう ~/.config/beszel/agent.env に置く:
#   HUB_URL=https://<server-monitor の機械名>.<tailnet 名>.ts.net
#   KEY="ssh-ed25519 ..."
#   TOKEN=...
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
        "DATA_DIR=%S/beszel-agent"
        # hub へは agent から接続する。予備の SSH 待ち受けは外に開けない
        "LISTEN=127.0.0.1:45876"
      ];
      EnvironmentFile = "%h/.config/beszel/agent.env";
      StateDirectory = "beszel-agent";
      UMask = "0077";
      Restart = "on-failure";
      RestartSec = 10;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
