# JetBrains Runtime 25 SDK extension

This extension provides the [JetBrains Runtime 25](https://github.com/JetBrains/JetBrainsRuntime)
JRE and JDK with native Wayland support for Swing apps. It excludes JCEF.

## Usage

Add the extension to your Flatpak manifest and run `install.sh` during
the build to bundle the JRE in `/app/jre`.

This example assumes `myapp.jar` sits next to the manifest. The launcher
selects `WLToolkit` when Flatpak exposes a Wayland display. Otherwise,
JBR uses its default X11 toolkit.

```yaml
app-id: com.example.MyApp
runtime: org.freedesktop.Platform
runtime-version: '26.08'
sdk: org.freedesktop.Sdk
sdk-extensions:
  - org.freedesktop.Sdk.Extension.jbr25
command: myapp

finish-args:
  - --socket=wayland
  - --socket=fallback-x11
  - --share=ipc
  - --env=JAVA_HOME=/app/jre
  - --env=PATH=/app/jre/bin:/app/bin:/usr/bin

modules:
  - name: jbr
    buildsystem: simple
    build-commands:
      - /usr/lib/sdk/jbr25/install.sh

  - name: myapp
    buildsystem: simple
    build-commands:
      - install -Dm755 myapp /app/bin/myapp
      - install -Dm644 myapp.jar /app/share/myapp/myapp.jar
    sources:
      - type: file
        path: myapp.jar
      - type: script
        dest-filename: myapp
        commands:
          - |
            set -- -jar /app/share/myapp/myapp.jar "$@"
            if [ -n "$WAYLAND_DISPLAY" ]; then
              set -- -Dawt.toolkit.name=WLToolkit "$@"
            fi
            exec java "$@"
```

Rebuild and publish your app after JBR security updates. Each app ships
its own copy of the runtime.

## Other runtime options

If your app needs the full JDK at runtime, use `/usr/lib/sdk/jbr25/installjdk.sh`
and change `/app/jre` to `/app/jdk` in `JAVA_HOME` and `PATH`.

For a smaller runtime, replace the `install.sh` command with a `jlink` call.
Source `enable.sh` in the same shell to set `JAVA_HOME` and `PATH`.
Adjust the module list for your app:

```sh
. /usr/lib/sdk/jbr25/enable.sh
jlink --no-header-files --no-man-pages \
  --add-modules java.desktop,java.naming,java.sql \
  --output /app/jre
```
