# SPDX-FileCopyrightText: 2025 Antoine Eiche <aei.ext@hackcyom.com>
#
# SPDX-License-Identifier: MIT

{ pkgs, libSecurix }:
let
  terminal = libSecurix.mkTerminal {
    name = "minimal";
    userSpecificModule = { };
    vpnProfiles = { };
    modules = [
      {
        securix = {
          graphical-interface = {
            kde = {
              enable = true;
            };
          };
          self = {
            mainDisk = "/dev/nvme0n1";
            machine = {
              hardwareSKU = "x280";
              inventoryId = 0;
            };
          };
        };
        users.users.user = {
          isNormalUser = true;
          password = "user";
        };
      }
    ];
  };
in
pkgs.testers.nixosTest {
  name = "minimal";
  nodes = {
    securix-unbranded-0 = {
      imports = terminal.modules;
    };
  };
  interactive.nodes.securix-unbranded-0 = {
    virtualisation = {
      memorySize = 4096;
      cores = 2;
    };
  };
  testScript = ''
    securix_unbranded_0.wait_for_unit("default.target")
    securix_unbranded_0.succeed("cat /etc/os-release | grep securix")
  '';
}
