# XCloud5 v1.3.6

## Исправление вылета при обновлении

Версии 1.3.4 и 1.3.5 вылетали с ошибкой CE-34878-0 при запуске системного установщика PS4 (BGFT). Теперь приложение этот установщик не запускает: проверенный пакет сохраняется в `/data/pkg`, а установка выполняется через GoldHEN.

**Установите 1.3.6 вручную:** скачайте `XCloud5-1.3.6-PS4.pkg` и установите его через Package Installer в GoldHEN. Само обновление до этой версии из 1.3.4 и 1.3.5 не установится.

## Updater crash fix

Versions 1.3.4 and 1.3.5 crashed with CE-34878-0 when starting the PS4 BGFT installer. The app no longer calls it: it saves the verified package to `/data/pkg`, and you install it with GoldHEN. Install 1.3.6 manually.

The fix has not yet been tested on a PS4. This release intentionally has no signed update manifest, so that older versions do not start the crashing installer.
