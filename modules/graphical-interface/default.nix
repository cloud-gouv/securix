# SPDX-FileCopyrightText: 2025 Ryan Lahfa <ryan.lahfa.ext@numerique.gouv.fr>
#
# SPDX-License-Identifier: MIT

{
  config,
  lib,
  ...
}:
let
  inherit (lib) mkIf;
  cfg = config.securix.graphical-interface;
in
{
  options.securix.graphical-interface = {
    enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      visible = false;
    };
    terminalVariant = lib.mkOption {
      type = lib.types.enum [
        "default"
        "kitty"
        "alacritty"
        "ghostty"
      ];
      default = "default";
    };
  };

  imports = [
    ./plasma.nix
    ./cinnamon.nix
    ./sway
    ./niri
    ./fonts.nix
    ./deprecated.nix
  ];

  config = mkIf (cfg.enable) {
    services.libinput.enable = true;
    services.xserver.enable = true;
    services.displayManager.sddm = {
      enable = true;
      settings = mkIf config.securix.admins.enable {
        Users.HideUsers = lib.concatMapAttrsStringSep "," (
          _: admin: admin.name
        ) config.securix.admins.accounts;
      };
    };
  };
}
