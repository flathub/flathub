#!/bin/sh

# Link policies from Flatpak extensions into the directories Coc Coc reads.
policy_root=/etc/opt/coccoc/policies
extension_policy_root=/app/coccoc/extensions/policies
for policy_type in managed recommended enrollment; do
  source_dir="$extension_policy_root/$policy_type"
  [ -d "$source_dir" ] || continue
  policy_dir="$policy_root/$policy_type"
  mkdir -p -- "$policy_dir" || continue

  # Flatpak's merge-dirs exposes each file as a symlink.
  find -L "$source_dir" -maxdepth 1 -type f -exec ln -sf -- '{}' "$policy_dir/" \;
done

# Keep Coc Coc on the bundled Widevine CDM. Zypak cannot load a copy from
# the profile with ExposeWidevine disabled.
profile_dir="${CHROME_CONFIG_HOME:-$XDG_CONFIG_HOME}/coccoc-browser"
widevine_path="$profile_dir/WidevineCdm"

(
  mkdir -p -- "$profile_dir" || exit 1
  if [ -d "$widevine_path" ]; then
    backup_dir=$(mktemp -d -- "$widevine_path.backup.XXXXXX") || exit 1
    mv -- "$widevine_path" "$backup_dir/" || exit 1
  fi
  touch -- "$widevine_path"
) || printf '%s\n' 'Could not prepare the Coc Coc Widevine profile path.' >&2

exec cobalt "$@"
