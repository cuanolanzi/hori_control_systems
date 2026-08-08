#!/usr/bin/env bash
set -euo pipefail

# Wine's DirectInput can enumerate a joystick over hidraw but still fail to
# read live reports from it for some devices (seen with the HORI TCS Wheel
# under GE-Proton: axes showed up in joy.cpl but never moved). Forcing Wine
# back onto its SDL joystick backend fixes it. This writes that one registry
# value into a given Proton prefix.

usage() {
	echo "Uso: $0 <percorso-wineprefix> <percorso-binario-wine>"
	echo
	echo "Esempio (Euro Truck Simulator 2, GE-Proton10-34):"
	echo "  $0 /mnt/jolly/SteamLibrary/steamapps/compatdata/227300/pfx \\"
	echo "     ~/.local/share/Steam/compatibilitytools.d/GE-Proton10-34/files/bin/wine"
	echo
	echo "Il percorso del prefix e' sotto <libreria-steam>/steamapps/compatdata/<appid>/pfx"
	echo "Il binario wine e' sotto <compatibilitytools.d>/<versione-proton>/files/bin/wine"
	exit 1
}

[ $# -eq 2 ] || usage

PREFIX="$1"
WINE="$2"

[ -d "$PREFIX" ] || { echo "Prefix non trovato: $PREFIX" >&2; exit 1; }
[ -x "$WINE" ] || { echo "Binario wine non trovato/eseguibile: $WINE" >&2; exit 1; }

WINEPREFIX="$PREFIX" "$WINE" reg add "HKCU\Software\Wine\DirectInput" /v DisableHidraw /t REG_SZ /d Y /f

echo
echo "Fatto. Chiudi completamente il gioco (e Steam, per sicurezza) e riavvia"
echo "prima di ritestare il volante: la modifica vale dal prossimo avvio del prefix."
