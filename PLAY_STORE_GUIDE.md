# Guía paso a paso: Publicar **Bastión de Hierro** en Google Play Store

Tu proyecto Android nativo ya está armado en `/home/antigravity/bastion-de-hierro/` con **Capacitor 7** (`targetSdkVersion = 35`), orientación horizontal automática (`sensorLandscape`), icono personalizado, banner promocional y funcionamiento 100% offline.

## Archivos listos para Play Store
- `www/index.html` — El juego completo (HTML5 Canvas + Web Audio + `localStorage`).
- `www/manifest.json` y `www/sw.js` — Soporte PWA offline.
- `android/` — Proyecto Android Studio listo para compilar `.apk` o `.aab`.
- `store-assets/play-store-icon-512.png` — Ícono oficial **512×512 px**.
- `store-assets/feature-graphic-1024x500.png` — Gráfico de funciones **1024×500 px**.

---

## 1. Generar la llave de firma (Keystore) — ¡hazlo solo UNA vez y guárdala bien!
En tu computadora (con JDK/Java instalado) ejecuta:
```bash
keytool -genkey -v -keystore bastion-release.jks -alias bastion -keyalg RSA -keysize 2048 -validity 10000
```
> **Importante:** No pierdas `bastion-release.jks` ni sus contraseñas. Sin esa llave no podrás subir actualizaciones futuras del juego.

---

## 2. Compilar el archivo `.aab` (Android App Bundle) firmado
1. Abre la carpeta `/home/antigravity/bastion-de-hierro/android` en **Android Studio**.
2. Ve a **Build → Generate Signed Bundle / APK...**
3. Elige **Android App Bundle** (`.aab`) — obligatorio en Google Play Store.
4. Selecciona tu `bastion-release.jks`, alias `bastion` y elige build variant **`release`**.
5. Android Studio generará: `android/app/release/app-release.aab`.

*(Alternativa desde terminal si configuras `signingConfigs` en `android/app/build.gradle`:)*
```bash
cd /home/antigravity/bastion-de-hierro
npx cap sync android
cd android && ./gradlew bundleRelease
```

---

## 3. Crear la app en Google Play Console
1. Regístrate en [Google Play Console](https://play.google.com/console) (pago único de **$25 USD**).
2. Pulsa **Crear app**:
   - **Nombre:** `Bastión de Hierro`
   - **Idioma predeterminado:** Español
   - **Tipo:** Juego · Gratis (o de pago)
   - **Package Name:** `com.bastiondehierro.juego` (puedes cambiarlo en `capacitor.config.json` y `android/app/build.gradle` antes de subirla).
3. Completa la ficha de la tienda:
   - **Ícono de app (512×512):** sube `store-assets/play-store-icon-512.png`.
   - **Gráfico de funciones (1024×500):** sube `store-assets/feature-graphic-1024x500.png`.
   - **Capturas de pantalla:** toma 4–6 screenshots jugando los niveles 1, 3, 5 y 6 desde tu celular o emulador (16:9 horizontal).
   - **Política de privacidad:** como el juego no recopila datos personales ni usa servidores externos, puedes alojar una política simple en GitHub Pages o Notion indicando que solo guarda el progreso localmente en el dispositivo (`localStorage`).
4. Completa **Cuestionario de clasificación de contenido (IARC)** y **Seguridad de datos** (sin recolección de datos).
5. **Prueba cerrada obligatoria:** Para cuentas personales nuevas, Google exige probar la app con **12 testers durante 14 días** en prueba cerrada antes de abrir **Producción**.
6. Sube `app-release.aab` → envía a revisión → ¡publicado!

---

## 4. Cómo actualizar el juego o cambiar el contenido
1. Edita `www/index.html` (por ejemplo, agrega más niveles al array `LEVELS` o más torres en `TOWER_TYPES`).
2. Sube `versionCode` y `versionName` en `android/app/build.gradle`.
3. Sincroniza y recompila:
   ```bash
   npx cap sync android
   cd android && ./gradlew bundleRelease
   ```

## 5. Conectar anuncios reales (AdMob) y compras (Play Billing)
La versión **2.0** ya incluye los ganchos `window.AdBridge` y `window.BillingBridge` en `www/index.html`:
- **Anuncios recompensados (AdMob):**
  Instala `@capacitor-community/admob`, inicialízalo y reemplaza `window.AdBridge.showRewarded(label, onReward)` para mostrar tu `RewardedAd` real y ejecutar `onReward()` al completar el video.
- **Packs de Gemas (Google Play Billing):**
  Conecta el plugin de compras dentro de la app (`capacitor-plugin-purchase` o `cordova-plugin-purchase`) dentro de `window.BillingBridge.purchasePack(pack, onSuccess)` verificando el recibo antes de llamar `onSuccess(pack)`.
- Los IDs de los packs configurados son: `pouch` (120 gemas), `chest` (450 gemas) y `vault` (1200 gemas).
