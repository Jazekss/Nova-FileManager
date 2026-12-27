# Nova File Manager + Nova Transfer
Android failu pārvaldnieks (Flutter, sakne) + Windows pavadonis (`desktop/nova_transfer`, Flutter).
Kopīgais šifrētais LAN protokols: `packages/nova_link` (pārošana, AES-GCM straumes, mesh).

## Būvēšana un testi
- `scripts/build.sh [android|windows|all]` → `BUILDS/`; pilnie žurnāli `scripts/logs/`.
- Testi: `flutter test` (saknē), tāpat `desktop/nova_transfer`; `dart test` mapē `packages/nova_link`.
- Versija 4 vietās: abi `pubspec.yaml`, `_appVersion` (desktop `main.dart`), `installer.iss`.
- Emulators: AVD `nova_test` (`-no-window -no-snapshot-save`), liekam `app-x86_64-release.apk`;
  atļaujas ar `appops set … MANAGE_EXTERNAL_STORAGE / GET_USAGE_STATS allow`. UI teksts: `uiautomator dump`.

## Svarīgi
- Teksti: `lib/l10n/*.arb` abās lietotnēs, pēc izmaiņām `flutter gen-l10n`. `generated/` ir gitā – neatjaunot ar `git checkout`.
- `Isolate.run` slēgumu neveidot `State` metodē (ievelk visu ekrānu, kļūda tikai izpildē) – top-level funkcija.
- Citas lietotnes kešu Android ļauj tīrīt tikai pašam: visu reizē (`ACTION_CLEAR_APP_CACHE`) vai lietotnes lapā.
- `StorageStats.dataBytes` jau satur kešu.
- `client_secret*.json` nekad nelikt gitā.
