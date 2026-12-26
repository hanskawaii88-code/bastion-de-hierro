# Bastión de Hierro (Iron Bastion) — v3.0

Juego de defensa de castillos (Tower Defense) listo para **Android / Google Play Store**, construido con HTML5 Canvas + Web Audio + **Capacitor 7**.

## Características
- **10 niveles en 6 biomas** (Pradera, Cañón, Glaciar, Volcán, Pantano y Cielo) + **∞ Modo Infinito** con récord guardado.
- **4 torres mejorables** (*Arquero*, *Cañón*, *Hielo*, *Arcano*) con **2 especializaciones distintas en Nivel 3** y vista previa de rango.
- **Sistema de Héroe caminante:** *Sir Valen* (guerrero) y *Lyra Arcana* (maga desbloqueable con gemas), XP en batalla y poder activo.
- **Hechizos tácticos:** *Meteoro* (caída animada con cráter) y *Ventisca* (congelación global), más preview de próxima oleada.
- **Retención y tienda:** Recompensa diaria de 7 días, 3 misiones dinámicas, Taller del Reino (estrellas), **Tienda Real** con ganchos listos para AdMob (`window.AdBridge`) y Google Play Billing (`window.BillingBridge`).
- **Audio y UX móvil:** Música medieval procedural + SFX con controles separados, idioma **ES / EN**, soporte offline (`sw.js` v3), botón **Atrás** de Android (`@capacitor/app`) y pantalla completa (`@capacitor/status-bar`).

## Estructura del proyecto
- `www/` — Código web del juego, PWA manifest, íconos y service worker.
- `android/` — Proyecto nativo Android Studio (`targetSdkVersion = 35`, `sensorLandscape`, `versionCode 3`, `versionName 3.0.0`).
- `store-assets/` — Ícono oficial (`512×512`) y Gráfico de funciones (`1024×500`) para Play Console.
- `privacy-policy.html` — Política de privacidad bilingüe (ES/EN) lista para **GitHub Pages**.
- `PLAY_STORE_GUIDE.md` — Guía paso a paso para firmar y publicar el `.aab` en Google Play Store.

## Compilar en Android Studio
```bash
npm install
npx cap sync android
npx cap open android
```
Luego sigue las instrucciones de firma y publicación en [`PLAY_STORE_GUIDE.md`](./PLAY_STORE_GUIDE.md).
