# GhostESP per ESP32-C3 Super Mini (con OLED e senza schermo)

## Stato attuale
2026-12-25: pubblicati il repository, la release `v2.2.3-pre4+c3supermini.1` e il flasher web.
Il flasher pubblicato funziona (provato dal proprietario).
Le due schede sono provate con le immagini della release (`docs/tested-features.md`). La pull
request #463 (display OLED) in GhostESP è aperta.

## Obiettivo
Distribuire GhostESP (firmware per microcontrollori ESP32, per prove su reti WiFi e Bluetooth) per
due schede ESP32-C3 Super Mini: codice, immagini compilate e flasher web (pagina che scrive il
firmware sulla scheda dal browser).

## Ramo e cartella di lavoro
- Cartella: la cartella di questo file. Ramo `main`.
- Destinazione: https://github.com/chinderdelis/ghostesp-esp32-c3-supermini (pubblico).
- Flasher: Cloudflare Pages (servizio di siti statici), progetto `ghostesp-c3-supermini`,
  indirizzo previsto https://ghostesp-c3-supermini.pages.dev.
- Sorgente di partenza: https://github.com/GhostESP-Revival/GhostESP, ramo `Development-deki`,
  commit in `upstream.lock`. `scripts/bootstrap.sh` la scarica in `GhostESP-src/` (non in git).

## Cosa è stato fatto
- Due correzioni unite in GhostESP (pull request #460 e #461, cioè richieste di unione).
- Supporto del display OLED 72x40 in `patches/` (pull request #463, aperta). Se viene unita,
  aggiornare `upstream.lock` e togliere le patch.
- Script in `scripts/`, pagina del flasher in `web/`, documentazione in `docs/`.

## Cosa è stato verificato (e come)
Prove a mano sulle schede, elencate in `docs/tested-features.md`.

## Cosa NON è verificato
- Il collegamento tra due schede (GhostLink).
- Il LED blu sulla scheda senza schermo.

## Prossimi passi
- Se la pull request #463 viene unita: aggiornare `commit` in `upstream.lock`, togliere le patch
  già unite da `patches/`, ricompilare.
- Nuova versione: `./scripts/bootstrap.sh`, `./scripts/build.sh oled`, `./scripts/build.sh plain`
  (serve ESP-IDF v6.1, indicato da `IDF_PATH`), provare con `./scripts/flash.sh oled|plain`,
  aggiornare il numero di versione in `web/index.html`, `web/firmware/manifest-*.json` e
  `README.md`, creare la release con i file di `dist/`, poi `./scripts/deploy-web.sh`.

## Regole di sicurezza specifiche
- Scrivere sulle schede, pubblicare su GitHub o Cloudflare e cancellare file solo con il consenso
  del proprietario.
- L'immagine completa cancella le impostazioni salvate sulla scheda.
- Una copia della memoria di una scheda può contenere password: non metterla nel repository.
