# org.polyfrost.OneClient

The official Flatpak of [OneClient/OneLauncher](https://polyfrost.org/projects/oneclient)

## Building

Please ensure you have flatpak installed before building.

```sh
flatpak run org.flatpak.Builder build --repo=repo org.polyfrost.OneClient.yaml --ccache --install-deps-from=flathub --force-clean --install --user
```

Building may take a while due to "fat" LTO being used on the main OneClient executable. This is normal.
