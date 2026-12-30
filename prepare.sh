#!/bin/sh
set -eu

profile=$1
destination=$2
common=$(dirname "$0")
mkdir "$destination"
cp -a "$profile"/airootfs "$profile"/efiboot "$profile"/grub "$profile"/syslinux \
    "$profile"/profiledef.sh "$profile"/pacman.conf "$profile"/bootstrap_packages.x86_64 \
    "$destination/"

for list in "$common"/packages/*.list "$profile"/packages/*.list; do
    cat "$list"
    printf '\n'
done > "$destination/packages.x86_64"
