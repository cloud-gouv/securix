# SPDX-FileCopyrightText: 2025 Ryan Lahfa <ryan.lahfa.ext@numerique.gouv.fr>
#
# SPDX-License-Identifier: MIT

{
  services.journald.settings.Journal = {
    SystemMaxUse = "5G";
  };
}
