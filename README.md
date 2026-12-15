# `re.fossplant.hammerfest`

This folder contains a Flatpak template for the https://codeberg.org/marin-m/hammerfest-loader GUI

## Local build instructions

## Build instructions

Build dependencies:

```
sudo apt install flatpak-builder flatpak build-essential \
    gir1.2-adw-1 gir1.2-gtk-4.0 python3-dev python3-pip \
    blueprint-compiler appstream git
sudo snap install --classic astral-uv
```

Then, run:

```
./build.sh
```

## Utilities

These command will generate a `python3-modules.yaml` file that can serve as a template for specifying the dependencies into `re.fossplant.hammerfest.yaml`:

```bash
cd
git clone git@github.com:flatpak/flatpak-builder-tools.git
git clone ssh://git@codeberg.org/marin-m/hammerfest-loader.git

cd ~/flatpak-builder-tools/pip
uv sync --all-groups --frozen
source .venv/bin/activate

cd ~/hammerfest-loader/packaging/flatpak
~/flatpak-builder-tools/pip/flatpak-pip-generator --yaml --pyproject-file ~/hammerfest-loader/pyproject.toml --ignore-pkg pygobject
```
