# SPDX-FileCopyrightText: 2026 Xavier Maso <xavier.maso.ext@numerique.gouv.fr>
#
# SPDX-License-Identifier: MIT

{ pkgs, libSecurix }:
{
  characterization = import ./characterization.nix {
    inherit pkgs libSecurix;
  };
  module-refactor = import ./module-refactor.nix {
    inherit pkgs libSecurix;
  };
  composition = import ./composition.nix { inherit pkgs libSecurix; };
  validation = import ./validation.nix { inherit pkgs libSecurix; };
}
