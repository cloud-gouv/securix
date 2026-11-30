# SPDX-FileCopyrightText: 2026 Pauline Legrand <pauline.legrand@numerique.gouv.fr>
# SPDX-FileContributor: 2026 Xavier Maso <xavier.maso.ext@numerique.gouv.fr>
#
# SPDX-License-Identifier: MIT

{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.securix.programs.generate-csr-piv;
in
{
  options.securix.programs.generate-csr-piv = {
    enable = lib.mkEnableOption "la génération de CSR depuis le slot PIV 9a d'une YubiKey";

    algorithm = lib.mkOption {
      type = lib.types.str;
      default = "RSA3072";
      description = "Algorithme par défaut. Surchargeable avec `-a`.";
    };

    subject = {
      organizationalUnit = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "Attribut OU du DN.";
      };
      organization = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "Attribut O du DN.";
      };
      country = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "Attribut C du DN.";
      };
    };

    grist = {
      url = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "https://grist.numerique.gouv.fr/o/docs/api/s/<id>";
        description = "URL de partage de l'API Grist. `null` : la CSR est seulement écrite dans ~/Documents.";
      };
      table = lib.mkOption {
        type = lib.types.str;
        default = "";
        description = "Nom de la table Grist.";
      };
      col = {
        username = lib.mkOption {
          type = lib.types.str;
          default = "";
          description = "Colonne Grist recevant le nom d'utilisateur.";
        };
        csr = lib.mkOption {
          type = lib.types.str;
          default = "";
          description = "Colonne Grist (pièce jointe) recevant la CSR.";
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [
      (pkgs.callPackage ./pkg.nix {
        inherit (config.securix.self) user;
        inherit (cfg) algorithm grist subject;
      })
    ];
  };
}
