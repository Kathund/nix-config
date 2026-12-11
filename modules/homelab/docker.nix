{ config, lib, ... }:
let
  program = "docker";
  cfg = config.modules.homelab.${program};
in
{
  options.modules.homelab.${program} = {
    enable = lib.mkEnableOption { description = "Enable ${program}"; };
  };

  config = lib.mkIf cfg.enable { virtualisation.${program}.enable = true; };
}
