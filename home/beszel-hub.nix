# beszel の管理画面と記録。
# 他のサーバーへは tailscale serve で公開する (手順は README)。
# 待ち受け先を変えるときだけ ~/.config/beszel/hub.env に書く:
#   BESZEL_LISTEN=<アドレス>:<ポート>
{ pkgs, ... }:
{
  systemd.user.services.beszel-hub = {
    Unit.Description = "Beszel monitoring hub";
    Service = {
      ExecStart = "${pkgs.beszel}/bin/beszel-hub serve --http=\${BESZEL_LISTEN} --dir=%S/beszel-hub";
      Environment = [ "BESZEL_LISTEN=127.0.0.1:16990" ];
      EnvironmentFile = "-%h/.config/beszel/hub.env";
      StateDirectory = "beszel-hub";
      WorkingDirectory = "%S/beszel-hub";
      UMask = "0077";
      # 起動直後で待ち受け先のアドレスがまだない場合もここで再試行される
      Restart = "on-failure";
      RestartSec = 10;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
