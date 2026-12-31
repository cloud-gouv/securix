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

    programs.dux-shell = {
      enable = true;
      systemd.enable = false;
    };

    programs.dux-search.enable = true;
    programs.dux-calendar.enable = true;
    programs.dux-files.enable = true;

    programs.noctalia = {
      enable = true;
      systemd.enable = false;
      recommendedServices.enable = true;
    };

    environment.systemPackages = with pkgs; [
      xwayland-satellite  # support x11 apps
      libnotify  # notify-send
      wl-mirror  # wayland mirror screen
      fuzzel     # simple menu selector
      dux-gop    # dux gop tool
    ];

    environment.etc."niri/config.kdl".source = ./config.kdl;
    environment.etc."niri/config.sh".source = ./config.sh;
  };
}
