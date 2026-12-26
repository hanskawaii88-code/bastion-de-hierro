#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-bastion-release.jks}"
ALIAS="${2:-bastion}"

echo "Generando llave de firma para Google Play Store: $OUT (alias: $ALIAS)"
echo "GUARDA ESTE ARCHIVO Y TUS CONTRASEÑAS EN UN LUGAR SEGURO."
keytool -genkey -v -keystore "$OUT" -alias "$ALIAS" -keyalg RSA -keysize 2048 -validity 10000

echo ""
echo "Listo. Si quieres que GitHub Actions firme el .aab automáticamente,"
echo "agrega estos 4 Secrets en Settings -> Secrets and variables -> Actions:"
echo "  ANDROID_KEYSTORE_BASE64  (contenido de: base64 -w0 $OUT)"
echo "  KEYSTORE_PASSWORD        (la contraseña del keystore)"
echo "  KEY_ALIAS                ($ALIAS)"
echo "  KEY_PASSWORD             (la contraseña de la llave)"
