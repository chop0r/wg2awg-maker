# WG2AWG Maker · Studio

Портативный конвертер для Windows: пакетно преобразует файлы `.conf` WireGuard в формат AmneziaWG. Работает локально, без установки.

**[Скачать для Windows](https://github.com/chop0r/wg2awg-maker/releases/latest)** · [English instructions](#english)

![WG2AWG Maker Studio: выбор папок, скрытое поле ключа и запуск конвертации](docs/studio.png)

## Быстрый старт

1. Скачайте `wg2awg-maker-Studio.exe` из раздела **Assets** и запустите его. Там же есть файл `SHA256SUMS.txt` для проверки.
2. Выберите папку с исходными `.conf`, отдельную папку для результата и введите приватный ключ. **Один введённый ключ используется для всего пакета.**
3. Нажмите **Конвертировать**, затем **Открыть папку**. Итог показывает количество готовых файлов; подробности доступны в журнале. Файлы с совпадающими именами пропускаются, исходники не перезаписываются.

В **Дополнительных параметрах** можно настроить поля под свою конфигурацию. Кнопка **Подобрать J** меняет только `Jc`, `Jmin` и `Jmax`. Остальные значения должны быть совместимы с вашим серверным профилем. Конвертер не проверяет работу туннеля и не меняет настройки VPN-сервера.

Ключ скрыт по умолчанию. Нажмите на значок глаза, чтобы показать или снова скрыть его. Ключ не пишется в журнал и настройки приложения, но содержится в готовых `.conf`: храните их как секреты. Оформление переключается между тёмной темой и «Терракотой». Используется локальный Segoe UI.

## English

WG2AWG Maker is a portable Windows app that batch converts WireGuard `.conf` files to AmneziaWG format. It runs locally and requires no installation. The current app interface is in Russian.

1. Get `wg2awg-maker-Studio.exe` from the [latest release](https://github.com/chop0r/wg2awg-maker/releases/latest). A SHA-256 manifest is included.
2. Pick the input folder (**Исходная папка**) and a separate output folder (**Папка для результата**). Enter the private key (**Приватный ключ**). The same entered key is used for the entire batch.
3. Click **Конвертировать** (Convert), then **Открыть папку** (Open folder). Expand the log for details. The app skips existing output files rather than overwriting them.

**Дополнительные параметры** opens advanced settings; **Подобрать J** randomizes only the J fields. Keep other settings compatible with your server profile. The app does not verify connectivity or change your VPN server. The eye button shows or hides the private key. The key is hidden by default. Output files include the private key and should be handled as secrets.

Source: [wg2awg-maker.ps1](wg2awg-maker.ps1). Previous builds remain in [Releases](https://github.com/chop0r/wg2awg-maker/releases).