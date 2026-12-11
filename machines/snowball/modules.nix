{
  config.modules = {
    dev = {
      bun.enable = true;
      javascript.enable = true;
      nodejs.enable = true;
    };
    dev.python.enable = true;
    hardware.networking.disableIPv6 = false;
    homelab = {
      docker.enable = true;
      mongodb.enable = true;
      pm2.enable = true;
      postgresql.enable = true;
      uptime-kuma = {
        enable = true;
        port = 4425;
      };
    };
  };
}
