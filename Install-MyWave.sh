#!/usr/bin/env bash
# Install or update MyWave from this local, extracted release on macOS/Linux.
set -euo pipefail
case "$(uname -s)" in Darwin|Linux) ;; *) echo 'Use the Windows installation instructions.' >&2; exit 1;; esac
command -v spicetify >/dev/null || { echo 'Spicetify was not found in PATH.' >&2; exit 1; }
source_dir="$(cd -- "$(dirname -- "$0")" && pwd -P)"
config="$(spicetify -c)"
[[ -f "$config" ]] || { echo 'Spicetify configuration not found. Configure Spicetify first.' >&2; exit 1; }
config_dir="$(cd -- "$(dirname -- "$config")" && pwd -P)"
target="$config_dir/CustomApps/my-wave"
files=(index.js extension.js style.css manifest.json)
for file in "${files[@]}"; do [[ -f "$source_dir/$file" ]] || { echo "Missing $file" >&2; exit 1; }; done
if [[ -d "$target" && "$(cd -- "$target" && pwd -P)" == "$source_dir" ]]; then echo 'Extract the new release into a separate directory and run the installer there.' >&2; exit 1; fi
printf 'Install MyWave from %s\nTo: %s\nClose Spotify before continuing. Proceed? [y/N] ' "$source_dir" "$target"
read -r answer
case "$answer" in y|Y|yes|YES) ;; *) echo 'Cancelled.'; exit 0;; esac
backup="$(mktemp -d "$config_dir/MyWave-backup-XXXXXXXX")"
cp -p "$config" "$backup/config-xpui.ini"
mkdir -p "$target"
for file in "${files[@]}"; do if [[ -f "$target/$file" ]]; then cp -p "$target/$file" "$backup/$file"; fi; done
rollback(){
  local status=$?
  trap - EXIT
  if [[ $status -ne 0 ]]; then
    echo "Installation failed. Restoring files from $backup" >&2
    for file in "${files[@]}"; do if [[ -f "$backup/$file" ]]; then cp -p "$backup/$file" "$target/$file"; else rm -f -- "$target/$file"; fi; done
    cp -p "$backup/config-xpui.ini" "$config"
    spicetify apply || true
  fi
  exit "$status"
}
trap rollback EXIT
for file in "${files[@]}"; do cp -p "$source_dir/$file" "$target/$file"; done
# Do not replace other enabled apps, or append MyWave if already configured.
if ! grep -Eq '^[[:space:]]*custom_apps[[:space:]]*=[[:space:]]*([^|]*\|)*[[:space:]]*my-wave[[:space:]]*(\||$)' "$config"; then
  spicetify config custom_apps my-wave
fi
spicetify apply
trap - EXIT
printf 'MyWave installed. Backup: %s\n' "$backup"
