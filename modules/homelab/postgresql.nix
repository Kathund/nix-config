{ config, lib, ... }:
let
  program = "postgresql";
  cfg = config.modules.homelab.${program};
in
{
  options.modules.homelab.${program} = {
    enable = lib.mkEnableOption { description = "Enable ${program}"; };
  };

  config = lib.mkIf cfg.enable { services.${program}.enable = true; };
}
