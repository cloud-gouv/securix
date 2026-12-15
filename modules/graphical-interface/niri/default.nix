{ config, lib, pkgs, ... }:
let
  cfg = config.securix.graphical-interface;
in
{
  options.securix.graphical-interface.niri = {
    enable = lib.mkEnableOption "enable niri graphical interface";
  };

  config = lib.mkIf (cfg.niri.enable) {
    securix.graphical-interface.enable = true;
    programs.niri.enable = true;

    programs.dux-shell.enable = true;
    programs.dux-search.enable = true;
    programs.dux-calendar.enable = true;
    programs.dux-files.enable = true;

    programs.noctalia = {
      enable = true;
      systemd.enable = true;
      recommendedServices.enable = true;
    };

    environment.etc."niri/config.kdl".source = pkgs.replaceVars ./config.kdl {};
    environment.etc."niri/default.kdl".source = pkgs.replaceVars ./config-niri-default.kdl {};
  };
}
