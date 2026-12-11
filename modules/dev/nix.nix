{
  config,
  inputs,
  lib,
  username,
  pkgs,
  ...
}:
let
  program = "nix";
  cfg = config.modules.dev.${program};
in
{
  options.modules.dev.${program} = {
    enable = lib.mkEnableOption { description = "Enable ${program}"; };
    nvf = lib.mkOption {
      type = lib.types.bool;
      default = true;
    };
  };

  config = lib.mkIf cfg.enable {
    nix = {
      optimise = {
        automatic = true;
        dates = [ "weekly" ];
      };
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        auto-optimise-store = true;
      };
    };
    programs = {
      nvf.settings.vim.languages.${program} = lib.mkIf cfg.nvf {
        enable = true;
        format.type = [ "nixfmt" ];
      };
      nh = {
        enable = true;
        clean = {
          enable = true;
          extraArgs = "--keep-since 30d --keep 20";
        };
        flake = config.modules.configPath;
        package = inputs.nh.packages.${pkgs.stdenv.hostPlatform.system}.default;
      };
    };
    home-manager.users.${username} = { pkgs, ... }: {
      programs = {
        nix-your-shell.enable = true;
        nix-index.enable = true;
      };
      home.packages = with pkgs; [
        nixfmt
        nixfmt-tree
        nixd
        compose2nix
        hydra-check
        nix-tree
        inputs.dix.packages.${pkgs.stdenv.hostPlatform.system}.default
        inputs.rom.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
      nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
    };
  };
}
