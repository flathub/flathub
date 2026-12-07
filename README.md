# TONE3000 LV2 for Flatpak hosts

Install the build tools from Flathub:

```sh
flatpak remote-add --user --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install --user flathub org.flatpak.Builder org.freedesktop.Sdk//26.08 \
  org.freedesktop.LinuxAudio.BaseExtension//stable
```

From the repository root, build the extension:

```sh
flatpak run --command=flathub-build org.flatpak.Builder --bundle-sources \
  org.freedesktop.LinuxAudio.Plugins.TONE3000.yaml
```

Install the build for your user:

```sh
flatpak install --user --or-update ./repo org.freedesktop.LinuxAudio.Plugins.TONE3000//26.08
```
