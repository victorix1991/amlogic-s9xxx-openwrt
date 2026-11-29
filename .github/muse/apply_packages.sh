#!/bin/bash
# Append the shared application set to a .config (run before `make defconfig`).
#   apply_packages.sh <packages.list> <path/.config>
# Each listed package is forced to =y; any earlier line for it is replaced.
set -e
list="$1"; cfg="$2"
[ -f "$list" ] || { echo "no package list: $list"; exit 1; }
[ -f "$cfg" ] || { echo "no config: $cfg"; exit 1; }
n=0
while read -r p; do
  p="${p%%#*}"; p="$(echo "$p" | tr -d '[:space:]')"
  [ -n "$p" ] || continue
  sed -i "/^CONFIG_PACKAGE_${p}=/d;/^# CONFIG_PACKAGE_${p} is not set/d" "$cfg"
  echo "CONFIG_PACKAGE_${p}=y" >> "$cfg"
  n=$((n + 1))
done < "$list"
echo "applied $n shared packages to $cfg"
