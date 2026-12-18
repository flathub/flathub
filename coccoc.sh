#!/bin/sh

# Link host policies into the directories Coc Coc reads inside the sandbox.
policy_root=/etc/opt/coccoc/policies
for policy_type in managed recommended enrollment; do
  policy_dir="$policy_root/$policy_type"
  host_policy_dir="/run/host$policy_dir"
  mkdir -p -- "$policy_dir" || continue

  if [ -d "$host_policy_dir" ]; then
    find "$host_policy_dir" -type f -exec ln -sf -- '{}' "$policy_dir/" \;
  fi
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
