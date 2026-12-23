# Flatpak

Flathub builds the app from source on its own infrastructure, so nothing here runs in `release.yml`. This directory is the content of the submission repo `flathub/ua.com.nicom.skyshield`.

| File                               | Role                                                    |
| ---------------------------------- | ------------------------------------------------------- |
| `ua.com.nicom.skyshield.yml`       | Flatpak manifest                                        |
| `cargo-sources.json`               | Pinned Rust dependencies for the offline build          |
| `ua.com.nicom.skyshield.metainfo.xml` | AppStream metadata for the store listing            |

The desktop entry and icon are installed from the pinned tag tarball (`packaging/linux/`, `packaging/icons/` in this repo), so they are not copied here.

## Regenerate `cargo-sources.json`

After `Cargo.lock` changes, run `flatpak-cargo-generator.py` from [flatpak-builder-tools](https://github.com/flatpak/flatpak-builder-tools/tree/master/cargo) (needs `tomlkit`, `aiohttp`, `PyYAML`):

```bash
python3 flatpak-cargo-generator.py Cargo.lock -o packaging/flatpak/cargo-sources.json
```

## Build and install locally

Needs Linux, `flatpak` and `flatpak-builder`:

```bash
flatpak install flathub org.freedesktop.Sdk//25.08 org.freedesktop.Sdk.Extension.rust-stable//25.08
flatpak-builder --user --install --force-clean --disable-rofiles-fuse build-dir packaging/flatpak/ua.com.nicom.skyshield.yml
flatpak run ua.com.nicom.skyshield
```

Checks before submitting:

```bash
flatpak run --command=appstreamcli org.freedesktop.Sdk//25.08 validate --no-net build-dir/files/share/metainfo/ua.com.nicom.skyshield.metainfo.xml
flatpak-builder-lint manifest packaging/flatpak/ua.com.nicom.skyshield.yml
flatpak-builder-lint repo build-dir
```

## Update for a release

1. Bump the `url` tag and `sha256` (`sha256sum` of the GitHub tag tarball) in the manifest.
2. Add the `<release>` entry and move the screenshot URLs in the metainfo to the new tag.
3. Regenerate `cargo-sources.json` when `Cargo.lock` moved.

`x-checker-data` on the source reports new tags to Flathub.
