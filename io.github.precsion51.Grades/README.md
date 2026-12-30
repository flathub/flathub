# Flathub submission — io.github.precsion51.Grades

What is in this folder:

| File | What it is |
|---|---|
| `io.github.precsion51.Grades.yml` | the flatpak-builder manifest |
| `io.github.precsion51.Grades.metainfo.xml` | AppStream metadata (name, summary, description, screenshot, release) |
| `io.github.precsion51.Grades.desktop` | desktop entry, named after the app id |
| `io.github.precsion51.Grades.svg` | the icon |
| `wgpu-clang` | the compiler wrapper `BLOOD_CC` points at |
| `flathub.json` | x86_64 only for the first build |

## 1. Put the app on GitHub

The manifest builds the app from a public git repo, so first push the public
`grades` source (main.blood, package.blood, package.lock) to
`github.com/precsion51/grades`, add a `LICENSE` (the metainfo says MIT — change
both if you pick another), a README and a screenshot at
`screenshots/grades-1.png`, then tag it:

    git tag v1.0.0 && git push --tags

The tag is what `sources: - type: git, tag: v1.0.0` in the manifest points at.
Every release bumps the tag in the manifest (and the `releases` entry in the
metainfo).

## 2. Try the build locally

    sudo pacman -S flatpak flatpak-builder
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    flatpak install flathub org.freedesktop.Platform//25.08 org.freedesktop.Sdk//25.08 org.freedesktop.Sdk.Extension.llvm21//25.08
    flatpak-builder --user --install --force-clean build-dir io.github.precsion51.Grades.yml
    flatpak run io.github.precsion51.Grades

## 3. Submit

1. Fork `flathub/flathub` and branch from `new-pr` (not master).
2. Copy this whole folder into the fork as `io.github.precsion51.Grades/`.
3. Push and open a pull request against `flathub:new-pr`.
4. A test build runs on the PR; when it passes, install it with the link the
   bot posts and check it, then merge.

## Notes

- The build has no network. `blood pkg fetch` would normally clone the `ui` and
  `ui.tokens` packages from the blood repo, so `blood-pkg-cache.tar.gz` carries
  that package cache (the fetched sources and their receipts); the build unpacks
  it and points `BLOOD_PKG_CACHE` at it, so the fetch finds all ten packages and
  `blood build --offline` runs from the cache.
- The compiler is the v0.0.26 release tarball; the llvm21 SDK extension gives
  clang, and `wgpu-clang` adds the wgpu-native headers and library.
- If the build fails on a missing header (wayland, xcb, xkbcommon, harfbuzz,
  freetype, fontconfig, dbus), the freedesktop SDK does not carry it — add a
  small module for that library, or open the PR and ask Flathub for advice.
- Drop `flathub.json` to build aarch64 too: the arm64 compiler tarball and
  wgpu-native zip are already listed in the manifest.
