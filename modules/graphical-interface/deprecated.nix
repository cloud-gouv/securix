{ lib, config, options, ... }:

let
  cfg = config.securix.graphical-interface;
in
{
  options.securix.graphical-interface = {
    variant = lib.mkOption {
      type = lib.types.enum [
        "kde"
        "sway"
        "cinnamon"
      ];
      example = "kde";
      visible = false;
    };
  };

  config = lib.mkIf (options.securix.graphical-interface.variant.isDefined) {
    securix.graphical-interface.kde.enable = (cfg.variant == "kde") ;
    securix.graphical-interface.cinnamon.enable = (cfg.variant == "cinnamon") ;
    securix.graphical-interface.sway.enable = (cfg.variant == "sway") ;

    assertions = [
      {
        # `cfg ? variant` is always true: the attribute exists even when the
        # option has no value, so check whether it is defined instead.
        assertion = options.securix.graphical-interface.variant.isDefined -> cfg.enable;
        message = "You must set `securix.graphical-interface.enable` to true to select a variant";
      }
    ];

    warnings = [
      "securix.graphical-interface.variant is deprecated; use securix.graphical-interface.${cfg.variant}.enable instead."
    ];
  };
}
