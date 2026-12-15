# `re.fossplant.hammerfest`

This folder contains a Flatpak template for the https://codeberg.org/marin-m/hammerfest-loader GUI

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
