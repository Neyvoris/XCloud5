# XCloud5 v1.4.0 — Safe updates

## Fixes

- **Updates no longer crash or get stuck.** Versions 1.3.8 and 1.3.9 started the PS4 system installer (BGFT) from inside the running app again, the same call that made 1.3.4 and 1.3.5 close with CE-34878-0. That could leave a stuck XCloud5 entry in the PS4 Downloads list. While it stays there, installing a new XCloud5 PKG through GoldHEN fails and the app cannot be deleted. 1.4.0 never starts the system installer: it downloads and verifies the new version, saves it to `/data/pkg`, and you install it with GoldHEN's Package Installer.
- The public build no longer links the PS4 BGFT and AppInstUtil system libraries at all.
- Public version **1.4.0**; PS4 `APP_VER=01.57`; Title ID **`XCLD00003`** unchanged, so it installs over earlier versions.

## If XCloud5 won't install or won't delete

1. Close XCloud5 (press and hold the PS button → Close Application).
2. Open **Notifications → Downloads**. If an XCloud5 entry is listed, select it, press Options and **Delete** it.
3. Restart the PS4 and load GoldHEN again.
4. Install `XCloud5-1.4.0-PS4.pkg` with GoldHEN's **Package Installer**. You can also delete XCloud5 first from the home screen (Options → Delete) if you want a clean install.
5. If XCloud5 still can't be deleted, use **Settings → Storage → System Storage → Applications**, or as a last resort **Safe Mode → 5. Rebuild Database** (keeps your data).

This release has no signed update manifest on purpose, so 1.3.8 and 1.3.9 do not try to install it with the system installer. Install it manually once; later versions are then placed in `/data/pkg` automatically.

---

## Исправления

- **Обновления больше не вылетают и не зависают.** Версии 1.3.8 и 1.3.9 снова запускали системный установщик PS4 (BGFT) прямо из работающего приложения. Это тот же вызов, из-за которого 1.3.4 и 1.3.5 закрывались с ошибкой CE-34878-0. После этого в списке «Загрузки» могла остаться зависшая задача XCloud5: пока она там, установка нового PKG через GoldHEN не проходит, а приложение нельзя удалить. 1.4.0 никогда не запускает системный установщик: новая версия скачивается, проверяется и сохраняется в `/data/pkg`, а устанавливается через Package Installer в GoldHEN.
- Версия **1.4.0**; `APP_VER=01.57`; Title ID **`XCLD00003`** не изменился.

## Если XCloud5 не устанавливается или не удаляется

1. Закройте XCloud5 (удерживайте кнопку PS → «Закрыть приложение»).
2. Откройте **Уведомления → Загрузки**. Если там есть XCloud5, выберите её, нажмите Options и **Удалить**.
3. Перезагрузите PS4 и снова запустите GoldHEN.
4. Установите `XCloud5-1.4.0-PS4.pkg` через **Package Installer** в GoldHEN.
5. Если приложение всё равно не удаляется: **Настройки → Память → Системное хранилище → Приложения** или **Безопасный режим → 5. Восстановить базу данных** (данные сохраняются).
