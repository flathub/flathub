# me.proton.Meet

Unofficial flatpak of Proton Meet, built from source in https://github.com/ProtonMail/WebClients.

This is a community maintained Proton package.

Report Flatpak issues here, and app issues to Proton.

## Updating

On `proton-meet-desktop@` tag release:

1. Update `tag` and `commit` of the WebClients source in `me.proton.Meet.yml`.
2. Regenerate `generated-sources.json` (below).
3. Update the release in `me.proton.Meet.metainfo.xml`.
4. If `packageManager` in the root `package.json` changed, update the pnpm archives (URL and sha512) in the manifest.

## Regenerating generated-sources.json

Some packages in the lockfile come from Proton's private registries and can't be downloaded. `strip-private-packages.py` writes a copy of the lockfile that fetches the published ones and leaves out the rest.

```sh
python3 -m venv .venv
.venv/bin/pip install aiohttp pyyaml
git clone --depth=1 https://github.com/flatpak/flatpak-builder-tools.git

TAG=proton-meet-desktop@X
curl -LO "https://raw.githubusercontent.com/ProtonMail/WebClients/$TAG/pnpm-lock.yaml"

.venv/bin/python strip-private-packages.py pnpm-lock.yaml pnpm-lock.public.yaml
PYTHONPATH=flatpak-builder-tools/node .venv/bin/python -m flatpak_node_generator \
  --electron-node-headers --no-playwright-browsers --pnpm-store-version v11 \
  pnpm pnpm-lock.public.yaml -o generated-sources.json
```

## Building locally

```sh
flatpak-builder --user --install --force-clean --install-deps-from=flathub \
  build-dir me.proton.Meet.yml
```
