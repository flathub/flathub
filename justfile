default:
    @just --list

clean:
    @echo "you must have trash-cli or similar installed for this script to work. i dont want to use rm -rf because it's scary"
    trash repo .flatpak-builder build

build-install:
    flatpak run org.flatpak.Builder build --repo=repo org.polyfrost.OneClient.yaml --ccache --install-deps-from=flathub --force-clean --install --user

build:
    flatpak run org.flatpak.Builder build --repo=repo org.polyfrost.OneClient.yaml --ccache --install-deps-from=flathub --force-clean

lint:
    flatpak run --command=flatpak-builder-lint org.flatpak.Builder --exceptions --debug repo repo

setup:
    flatpak remote-add --if-not-exists --user flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    flatpak install -y flathub org.flatpak.Builder
    
    