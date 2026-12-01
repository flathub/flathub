# Wazo Desktop

This repo hosts the flatpak installer of [Wazo
Desktop](https://wazo.io/fr/download)

Wazo Desktop is a desktop application for business telephony, developed by
[Wazo](https://wazo.io). It connects to a company's Wazo telephone system and
lets employees manage calls from their computer.

This work is not supported by Wazo Communication Inc. The flatpak data does not
embed Wazo Desktop, the application is downloaded at install time from the Wazo
servers.

## Installing

```bash
flatpak install io.wazo.Wazo
```

## Build

Assuming you have already cloned this repository, install org.flatpak.Builder:

```bash
flatpak install -y flathub org.flatpak.Builder
```

Then build the flatpak:

```bash
flatpak run --command=flathub-build org.flatpak.Builder io.wazo.Wazo.yaml
```

And install it:

```bash
flatpak install --user -y ./repo io.wazo.Wazo
```

## Issue reporting

**Please only report issues in this repo that are specific to the flatpak
version.**

Make sure the issue is flatpak-related by trying to replicate it using the
official AppImage release.
