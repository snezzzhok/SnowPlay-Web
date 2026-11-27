# ❄︎ SnowPlay — Web и macOS

## Скачать и запустить

**[⬇ Скачать SnowPlay для macOS](https://github.com/snezzzhok/SnowPlay-Web/raw/refs/heads/main/dist/SnowPlay-macOS.zip)** · [Открыть в браузере](https://snezzzhok.github.io/SnowPlay-Web/)

Требуется **macOS 13 или новее**. Архив подходит для **Apple Silicon и Intel**.

1. Нажмите **Скачать SnowPlay для macOS**. В папке **Загрузки** дважды щёлкните по `SnowPlay-macOS.zip`, если он ещё не распакован. `SnowPlay.app` появится в той же папке.
2. Перетащите `SnowPlay.app` в папку **Программы / Applications**.
3. Откройте `SnowPlay` из этой папки. Если появится **SnowPlay Not Opened**, см. шаги ниже.
4. Нажмите **снежинку в строке меню** в верхней части экрана, чтобы открыть управление снегом, ёлкой, снеговиками и сценками. Значок может оказаться в скрытой части строки меню, если вы используете менеджер значков.
5. Для выхода нажмите правой кнопкой на снежинку и выберите **Quit SnowPlay**.

### Если macOS показывает «SnowPlay Not Opened»

У текущей сборки нет нотариализации Apple. Если в сообщении сказано, что Apple не удалось проверить SnowPlay, и вы скачали ZIP по ссылке выше, macOS позволяет вручную подтвердить запуск этого приложения. [Инструкция Apple](https://support.apple.com/ru-ru/102445).

1. После попытки открыть SnowPlay из папки **Программы** закройте предупреждение кнопкой **Готово / Done**.
2. Откройте ** → Системные настройки → Конфиденциальность и безопасность**. Прокрутите вниз до раздела **Безопасность**.
3. Рядом с сообщением о **SnowPlay** нажмите **Всё равно открыть / Open Anyway** и подтвердите запуск. Если macOS запросит пароль или Touch ID, подтвердите действие.

Кнопка доступна около часа после попытки запуска. Если она исчезла, снова откройте SnowPlay из **Программ** и вернитесь в настройки. После подтверждения macOS запомнит разрешение для этой копии приложения. [Руководство macOS](https://support.apple.com/en-us/guide/mac-help/mh40617/mac).

Если сообщение говорит, что приложение повреждено или может навредить компьютеру, используйте браузерную версию. Выпуск с нотариализацией Apple появится в [GitHub Releases](https://github.com/snezzzhok/SnowPlay-Web/releases).

### Снег на окнах

Для снега на окнах и эффектов, учитывающих их расположение, откройте правой кнопкой меню снежинки → **Enable Window Accessibility…** и разрешите SnowPlay в **Конфиденциальность и безопасность → Универсальный доступ / Accessibility**. Затем перезапустите приложение. Обычный снег работает сразу после запуска.

### Windows, Linux и браузер

[Открыть браузерную версию SnowPlay](https://snezzzhok.github.io/SnowPlay-Web/). Она работает внутри вкладки. Настольные эффекты реализованы в приложении macOS. [Исходники браузерной версии](https://github.com/snezzzhok/SnowPlay-Web) · [инструкции](Docs/Browser-Public-Version.md).

### English quick start

**[Download SnowPlay for macOS](https://github.com/snezzzhok/SnowPlay-Web/raw/refs/heads/main/dist/SnowPlay-macOS.zip)**. Unzip it in **Downloads**, move **SnowPlay.app** to **Applications**, and open it. The app supports Apple Silicon and Intel on macOS 13 or later. Click the **snowflake in the menu bar** to open the controls. Right-click it and choose **Quit SnowPlay** to exit.

If macOS says Apple couldn't verify SnowPlay and you downloaded the ZIP using the link above, dismiss the alert. Go to **System Settings → Privacy & Security**, scroll to **Security**, click **Open Anyway** for SnowPlay, and confirm. If macOS reports that SnowPlay is damaged or could harm your computer, use the browser version. [Apple Support](https://support.apple.com/en-us/102445).

[Use SnowPlay in your browser](https://snezzzhok.github.io/SnowPlay-Web/) on Windows, Linux, or macOS.

## О приложении

Нативная редакция **Living Winter World**: снег с массой, гномы с машиной, доставка ёлки, ручные активности Йети и Snow Duel. По умолчанию снег умеренный, размер хлопьев 2,5×, окна чистые; снегопад идёт за рабочими окнами. Сюжетные сценки запускаются кнопками, автоматического Санты нет.

[Отчёт Living Winter и ограничения проверки](Docs/Living-Winter-Report.txt) · [контрольные кадры](Docs/Living-Frames) · [результат нативных сцен](Docs/living-native-result.json).

Ранее опубликованная самостоятельная браузерная сцена описана в [отдельном отчёте](Docs/Browser-Public-Version.md). Этот выпуск обновляет нативное приложение macOS.

Предыдущая редакция: [Нижний зимний мир](Docs/Floor-World-Revision.md). [Анимация нативных сценариев](Docs/floor-native-preview.gif), [MP4](Docs/floor-native-preview.mp4), [вид пульта](Docs/floor-panel-live.png).

## Что находится в репозитории

- Корневые `index.html`, JS/CSS, `assets/`, `web-tests/` и `checks/` — существующая публичная браузерная сцена. Её рабочие файлы сохранены.
- `Sources/`, `Tests/`, `Package.swift`, `SnowPlay.xcodeproj/`, `Scripts/` — нативное macOS-приложение.
- `dist/SnowPlay-macOS.zip` — локальная сборка macOS с подписью ad-hoc для разработки.
- `LegacyAssets/` — архив первоначальных моделей. Это имя не конфликтует с браузерной папкой `assets/` на macOS.
- [Инструкции браузерной версии](Docs/Browser-Repository-README.md). `npm test` запускает её тесты; `swift test` — тесты нативного ядра.

## Запуск macOS-приложения

Для установки используйте ссылку **Скачать SnowPlay для macOS** в начале README. Меню **Code → Download ZIP** скачивает весь репозиторий.

После локальной сборки приложение находится в `dist/SnowPlay.app`.

```sh
open dist/SnowPlay.app
```

Снежинка в строке меню открывает пульт. Сервер работает на `127.0.0.1` со случайным портом. Эффекты работают, пока запущено приложение. Автозапуск добавляется вручную через настройки macOS.

Для точной геометрии чужих окон и шапочек Dock нужен **Accessibility**: меню **Enable Window Accessibility…**, затем разрешение в System Settings → Privacy & Security → Accessibility. Для самого рисования снега дополнительное разрешение не нужно. Приватные API не используются.

## Управление

Нативный пульт содержит пять вкладок:

- **Snow:** количество, скорость, стрелка ветра 180°, необязательный снег на окнах, стряхивание, снегоуборщик, Санта, подарок и режимы Focus/Balanced/Play. На Dock снега нет.
- **Tree:** выбор места, доставка за 6,5 секунды машины с гномом, три размера, звёзды/шарики/гирлянды, три крепления игрушек, подарки и удаление Йети с топором.
- **Snowman & Yeti:** ручная лопата, до пяти независимых снеговиков, сбор снежков из сугроба и бросок жестом; разрушение настоящим снежком, сюрприз, уклонение, кормление.
- **Duel:** по пять HP, угол и сила курсором, пять секунд на ход, физические столкновения, две сценки эвакуации; Escape завершает игру.
- **Lights:** крепления, провисание, палитры, мягкий свет, несколько нитей, удаление выбранной и шапочки Dock.

Настройки сохраняются в `~/Library/Application Support/SnowPlay/settings.json`. Старые данные ручных проверок сохраняются отдельно для совместимости; в компактном пульте чек-лист и сброс настроек скрыты.

## Сборка и ресурсы

Для сборки исходников нужны macOS 13+, Swift 6+ из Xcode или совместимых Command Line Tools. Ресурсы уже включены в репозиторий.

```sh
swift build
swift test
Scripts/package.sh
python3 Scripts/check-package.py
# В активном сеансе рабочего стола macOS, с запуском приложения:
python3 Scripts/check-package.py --smoke
# Intel-сборка на Mac с Intel или с установленной Rosetta:
python3 Scripts/check-package.py --smoke --arch x86_64
```

`package.sh` собирает обе архитектуры, создаёт универсальное приложение с ресурсами, проверяет подпись и обновляет `dist/SnowPlay-macOS.zip` вместе с `dist/SHA256SUMS.txt`. Для упаковки используются Swift, Python 3 со стандартной библиотекой и системные инструменты macOS. Проверка готового ZIP использует Python 3 со стандартной библиотекой и распаковывает приложение в отдельную временную папку. Режим `--smoke` проверяет запуск, загрузку пульта, изображений и работу кнопки паузы с временными настройками.

В среде с конфликтующими модулями Command Line Tools можно использовать имеющийся локальный обход.

```sh
Scripts/local-build.sh build
Scripts/test-core.sh
SNOWPLAY_LOCAL_TOOLCHAIN_WORKAROUND=1 Scripts/package.sh
```

`test-core.sh` использует XCTest при доступном Xcode. Для локального CLT предусмотрен assertion-адаптер. Шаблоны автоматизации находятся в [Docs/CI-Templates](Docs/CI-Templates).

### Публичный релиз macOS

Для выпуска нужны членство в Apple Developer Program, сертификат **Developer ID Application** с закрытым ключом и доступ к сервису нотариализации. [Настройка Developer ID](https://developer.apple.com/developer-id/) · [Нотариализация Apple](https://developer.apple.com/documentation/security/notarizing-macos-software-before-distribution).

На Mac с установленным сертификатом создайте профиль `notarytool` в Связке ключей и соберите релиз. Для `SNOWPLAY_SIGN_IDENTITY` используйте имя сертификата или его SHA-1 из `security find-identity -v -p codesigning`.

```sh
xcrun notarytool store-credentials snowplay-release
SNOWPLAY_SIGN_IDENTITY='Developer ID Application: Your Name (TEAMID)' \
  SNOWPLAY_NOTARY_PROFILE=snowplay-release Scripts/package.sh --release
python3 Scripts/check-package.py --notarized dist/release/SnowPlay-macOS.zip
```

Скрипт подписывает универсальную сборку с hardened runtime и защищённой меткой времени, дожидается статуса `Accepted` у Apple и прикрепляет билет к приложению. Перед выгрузкой результатов он распаковывает итоговый ZIP и проверяет подпись, билет и политику macOS. Для ручного релиза приложите `dist/release/SnowPlay-macOS.zip` и `dist/release/SHA256SUMS.txt` к черновику в GitHub Releases.

[GitHub Actions](.github/workflows/release.yml) создаёт такой черновик при отправке тега `v*`. Для запуска добавьте следующие секреты в **Settings → Secrets and variables → Actions**.

- `MACOS_CERTIFICATE_BASE64` — файл `.p12` с Developer ID Application и закрытым ключом, закодированный в Base64.
- `MACOS_CERTIFICATE_PASSWORD` — пароль экспорта `.p12`.
- `APPLE_NOTARY_ID`, `APPLE_NOTARY_TEAM_ID` и `APPLE_NOTARY_APP_PASSWORD` — учётная запись Apple, идентификатор команды и пароль приложения для `notarytool`.

Перед публикацией проверьте ZIP на другом Mac, где SnowPlay ещё не запускали. Скачайте его браузером, распакуйте, перенесите приложение в Applications и откройте из Finder. После проверки опубликуйте черновик.

Сохранены 63 оригинальных SVG и исходный манифест библиотеки. World-реестр содержит 63 собственных/производных дополнения; старый замок остаётся неиспользуемым архивным ресурсом. Всего 126 зарегистрированных ресурсов, 131 подготовленных источников текстур 1×/2×, 30 компонентов персонажей и машины в двух общих атласах 1024×1024. Каталог ресурсов не используется для вырезания спрайтов; конвертации SVG на кадре нет.

```sh
python3 Scripts/prepare-floor-art.py
python3 Scripts/prepare-living-art.py
python3 Scripts/prepare-assets.py
python3 Scripts/prepare-assets.py --check
python3 Scripts/generate-xcode-project.py
```

Текущие компоненты создаёт `Scripts/prepare-living-art.py`, атласы собирает `Scripts/pack-character-atlas.py`, каталог пульта строится из манифестов. Оригинальные SVG сохранены, производный ствол ёлки отделён от неподвижной тени.

## Проверки

```sh
Scripts/test-core.sh
Scripts/test-living-native.sh
python3 Scripts/test-local-api.py
# После разблокировки Mac:
python3 Scripts/performance-living.py
python3 Scripts/test-window-effects.py
```

`test-living-native.sh` проверяет настоящие AppKit/SpriteKit-контроллеры в изолированной собственной сцене: 20 доставок/удалений ёлки, контакт с рукой, сборку/разрушение снеговика, подарок без Санты, обе концовки дуэли, 20 выходов, сюрприз и кормление. Кадры сохраняются в `Docs/Living-Frames`; содержимое чужих окон не захватывается.

Для изолированной видимой проверки на активном Mac: `python3 Scripts/build-live-mac-check.py`, затем `SNOWPLAY_RESOURCE_ROOT="$PWD/Sources/SnowPlay/Resources" .build/SnowPlayLiveCheck.app/Contents/MacOS/SnowPlayLiveCheck --config "$PWD/.build/live-manual-settings.json"`. Тест завершается через 120 секунд или кнопкой «Завершить»; `--panel` проверяет нативный пульт. Эти команды не используют обычный файл настроек.

Панель WebKit проверяется через `Scripts/WebPanelCheck.swift` и `Scripts/test-web-panel.py`; проверки окон используют `Scripts/WindowFixture.swift`. После разблокировки прошли живые переходы собственного NSWindow (move/resize/minimize/restore/close), настоящий обработчик menu bar → NSPopover и ввод Space/клик/drag в собственной видимой сцене. Это не проверка всех сторонних приложений и прозрачного настольного ввода. Живые native callbacks менялись примерно от 40 до 60/с; стабильные 60 FPS и presented GPU timestamps **не подтверждены**. Отдельный bitmap CPU-work также не является временем показанного кадра. См. `Docs/Living-Winter-Report.txt`, `Docs/living-live-performance.json` и `Docs/living-visible-preview.json`.

Нельзя гарантировать нулевую задержку публичной геометрии или произвольный порядок слоёв между чужими окнами. Для неоднозначной геометрии применяется безопасное скрытие. Полная приёмка нескольких физических дисплеев, Spaces, Stage Manager и Mission Control на текущем проходе не выполнялась.

## Приватность и история

Нет аккаунтов, аналитики, захвата содержимого экрана самим приложением, чтения документов или записи клавиш/звука. Используются метаданные геометрии окон и курсор для включённых эффектов. Локальный HTTP проверяет Host/Origin/сессионный токен и размеры запросов; внешних сетевых сервисов в приложении нет.

Предыдущие материалы сохранены как история: [Interactive Winter World](Docs/Interactive-Winter-World.md), [исследование референсов](Docs/Reference-Research/Analysis.md), [интеграция ассетов](Docs/Asset-Integration-Report.md), [платформенные ограничения](Docs/Feasibility.md). Текущее ТЗ Living Winter имеет приоритет над историческими сценариями Dock/площадки и выпуском без Йети.

Последняя версия пульта — на английском: Snow / Tree / Snowman / Duel / Lights. Убраны Reset, More, ручной чек-лист, статистика и переключатель автоматической сборки. Настройки и прежний локальный API совместимы; данные старых ручных проверок не удаляются.

Build a snowman включает ручную лопату на нижнем снегу. Удерживай кнопку мыши и катай три шара; они растут за счёт реальной массы сугроба и затем складываются в снеговика. Завершение возвращает обычный курсор, Escape отменяет лепку и возвращает массу незавершённых шаров. Временный слой лепки расположен над Dock/окнами, после завершения удаляется. Ёлка по-прежнему выбирается курсором с превью. Дуэль: курсор задаёт угол/силу, клик бросает снежок, ход 5 секунд.

Проверка ручной лепки без зависимости от блокировки экрана: `python3 Scripts/test-shovel.py` (реальные Cocoa-события в собственном контроллере с подготовленным снегом; не физический жест на рабочем столе). `Docs/shovel-result.json` и `Docs/simple-panel-check-result.json` содержат точный scope последних проверок.

После разблокировки выполнен и видимый проход CUA в отдельном профиле с естественным накоплением снега: Build a snowman → ввод drag → готовая трёхкомпонентная модель и автоматическое завершение. Scope и результат: `Docs/shovel-live-result.json`.


Доработка механик 14 ноября 2026: до пяти сохраняемых снеговиков; радиус лепимого шара до 26 pt, высота готовой модели до 96 pt. Snowman → Roll & throw включает сбор снега движением курсора; зажать шар, резко переместить мышь и отпустить — бросок. Move snowmen позволяет переместить любую модель даже при открытых рабочих окнах. Done/Esc закрывает интерактивный слой. Подсказки о лепке остаются в пульте. Йети виден на отдельном пропускающем клики слое во время ручных сцен; его бросок летит 1,3 с. Доставка ёлки длится 6,5 с, машина и гном уходят в разные стороны.

Проверки и ограничения именно этой доработки: [Mechanics-Report.txt](Docs/Mechanics-Report.txt), `Docs/mechanics-result.json`, `Docs/mechanics-live-result.json`. 79 методов ядра прошли. Программная Cocoa-проверка ввода не заменяет физический клик на рабочем столе; после разблокировки Mac физические клики/drag в собственной видимой сцене также прошли. Подробности: `Docs/mechanics-physical-input-result.json`. Выбор свободного участка рабочего стола и presented GPU frames этим тестом не подтверждаются.


Оптимизация для слабого Mac (14 ноября 2026): кэш Dock/статических слоёв/свечения гирлянд, слежение за окнами по необходимости, ускорение пула и broad phase частиц, адаптивная частота неподвижного фона. На Apple M1 в одинаковых последовательных сценариях CPU процесса снизился примерно на 78% без снега и на 39% при 1136 снежинках. Существенной экономии RAM не подтверждено. Методика и ограничения: [Optimization-Report.txt](Docs/Optimization-Report.txt), исходные данные `Docs/optimization-summary.json`. Настройки пользователя сохранены.
