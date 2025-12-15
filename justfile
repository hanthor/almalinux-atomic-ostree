# SPDX-FileCopyrightText: Fedora Atomic Desktops maintainers
# SPDX-License-Identifier: MIT

# Explicitely allow overriding variables and recipes from imported justfiles
set allow-duplicate-variables := true
set allow-duplicate-recipes := true

# Set a default for some recipes
default_variant := "gnome"
default_arch := "default"

# Just doesn't have a native dict type, but quoted bash dictionary works fine
pretty_names := '(
    [gnome]="AlmaLinux Atomic GNOME"
    [kde]="AlmaLinux Atomic KDE"
    [kde-mobile]="AlmaLinux Atomic KDE Mobile"
    [sway]="AlmaLinux Atomic Sway"
    [budgie]="AlmaLinux Atomic Budgie"
    [cosmic]="AlmaLinux Atomic COSMIC"
    [base]="AlmaLinux Atomic Base"
)'
volume_id_substitutions := '(
    [gnome]="AAG"
    [kde]="AAK"
    [kde-mobile]="AAKM"
    [sway]="AAS"
    [budgie]="AAB"
    [cosmic]="AAC"
    [base]="AABASE"
)'

# Override validation recipe
validate:
    ./fedora-atomic-desktops/ci/validate

import 'fedora-atomic-desktops/justfile'
