{
  imports = [
    ./hardware-configuration.nix
    ./modules.nix
  ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    useOSProber = true;
  };

  users.motd = ''
     ____                      _           _ _    _______
    / ___| _ __   _____      _| |__   __ _| | |  / /___ /
    \___ \| '_ \ / _ \ \ /\ / / '_ \ / _` | | | / /  |_ \
     ___) | | | | (_) \ V  V /| |_) | (_| | | | \ \ ___) |
    |____/|_| |_|\___/ \_/\_/ |_.__/ \__,_|_|_|  \_\____/
  '';

  networking.firewall.allowedTCPPorts = [
    5555 # api proxy
    11552 # out of your element
    27017 # mongo
  ];
}
