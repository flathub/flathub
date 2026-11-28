#!/bin/sh
# Abre o app dentro do Flatpak.
# - O app fica em /app/extra (Flathub: baixado da release na instalação, extra-data)
#   ou em /app/deck-obs-control (build local, extraído no build).
# - CHROME_DESKTOP: a janela se liga ao atalho do Flatpak (ícone certo na barra).
# - TMPDIR: pasta comum às instâncias, para a segunda abertura achar a primeira.
# - --password-store=gnome-libsecret: a senha do OBS vai para o cofre pelo serviço
#   de segredos (GNOME Keyring ou KWallet). Pelo caminho próprio do KWallet 6, o
#   Electron cai na chave fixa e a senha fica só ofuscada.
# - zypak-wrapper: sandbox do Chromium dentro do Flatpak (vem do Electron2.BaseApp).
APP=/app/extra/deck-obs-control
[ -x "$APP/deck-obs-control" ] || APP=/app/deck-obs-control
export CHROME_DESKTOP=io.github.generson_a_silva.deck-obs-control-releases.desktop
export TMPDIR="$XDG_RUNTIME_DIR/app/$FLATPAK_ID"
exec zypak-wrapper "$APP/deck-obs-control" --password-store=gnome-libsecret "$@"
