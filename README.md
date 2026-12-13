<p align="center">
  <img src="./assets/mywave-icon.jpg" width="104" alt="Логотип MyWave">
</p>

<h1 align="center">MyWave</h1>

<p align="center"><strong>Персональная музыкальная волна внутри Spotify</strong></p>

<p align="center">
  <a href="https://github.com/z7413130-a11y/MyWave/releases"><img alt="MyWave 0.9.9 AI Beta" src="https://img.shields.io/badge/MyWave-0.9.9%20AI%20Beta-1DB954?style=flat-square"></a>
  <a href="./LICENSE"><img alt="MIT" src="https://img.shields.io/badge/License-MIT-1DB954?style=flat-square"></a>
  <a href="#установка"><img alt="Windows, macOS, Linux" src="https://img.shields.io/badge/Desktop-Windows%20%7C%20macOS%20%7C%20Linux-292929?style=flat-square"></a>
  <a href="https://spicetify.app/docs/customization/custom-apps"><img alt="Spicetify Custom App" src="https://img.shields.io/badge/Spicetify-Custom%20App-1DB954?style=flat-square"></a>
</p>

<p align="center">
  <a href="https://github.com/z7413130-a11y/MyWave/releases"><strong>Релизы</strong></a>
  · <a href="#установка">Установка</a>
  · <a href="https://github.com/z7413130-a11y/MyWave/issues">Сообщить об ошибке</a>
  · <a href="./README.en.md">English</a>
</p>

MyWave добавляет в настольный Spotify собственную страницу с музыкальной волной. Запустите персональный подбор, выберите трек или плейлист как отправную точку либо настройте музыку под настроение и занятие. Управлять волной можно со страницы MyWave и из правой панели Spotify.

<p align="center">
  <a href="./assets/personal-wave.png"><img src="./assets/personal-wave.png" width="860" alt="Персональная волна в Spotify"></a>
</p>

<table>
  <tr>
    <td width="50%" align="center"><a href="./assets/track-wave.png"><img src="./assets/track-wave.png" width="420" alt="Волна по треку"></a></td>
    <td width="50%" align="center"><a href="./assets/paused-wave.png"><img src="./assets/paused-wave.png" width="420" alt="Волна на паузе"></a></td>
  </tr>
  <tr>
    <td align="center">Волна по треку</td>
    <td align="center">Волна на паузе</td>
  </tr>
</table>

<table>
  <tr>
    <td width="72%" align="center"><a href="./assets/recommendations.png"><img src="./assets/recommendations.png" width="620" alt="Волна дня, жанры и любимые исполнители"></a></td>
    <td width="28%" align="center"><a href="./assets/mini-wave.png"><img src="./assets/mini-wave.png" width="190" alt="Мини-волна в правой панели Spotify"></a></td>
  </tr>
  <tr>
    <td align="center">Волна дня, жанры и любимые исполнители</td>
    <td align="center">Мини-волна в правой панели Spotify</td>
  </tr>
</table>

## Возможности

| Функция | Как работает |
| --- | --- |
| Персональные рекомендации | Подбор учитывает музыкальные предпочтения и выбранные фильтры. Есть волна дня, подборки по жанрам и рекомендации в стиле любимых исполнителей. |
| MyWave AI Beta | Опишите, какую музыку хотите услышать. При включённом ИИ приложение использует выбранную вами модель, а треки ищет в каталоге Spotify. Обычный режим доступен без API-ключа. |
| Динамическая волна | Анимация работает на Canvas и может подхватывать цвета обложки текущего трека. |
| Лайки и дизлайки | MyWave учитывает отметки «Нравится» из Spotify. Дизлайк доступен рядом с кнопкой сохранения трека, влияет на будущий подбор и отменяется повторным нажатием. |
| Музыкальная статистика | Время прослушивания, сессии, уникальные треки и исполнители учитываются во время работы MyWave. |
| Мини-волна и полноэкранный режим | Откройте компактную волну в правой панели Spotify или разверните визуализацию на весь экран. |
| Темы Spicetify | MyWave автоматически подхватывает цвета активной темы. |
| Адаптивная графика | Автоматический режим подбирает разрешение Canvas и частоту кадров под производительность устройства. За пределами видимой области отрисовка приостанавливается. |
| Проверка обновлений | MyWave может автоматически проверять GitHub Releases и уведомлять о новой версии. Способ установки описан в разделе [«Обновление и ИИ»](#обновление-и-ии). |

## Установка

Используйте настольный Spotify и совместимую версию Spicetify. При первой установке Spotify откройте его и войдите в аккаунт, чтобы клиент создал настройки. Затем полностью закройте Spotify.

[Скачайте ZIP текущей версии](https://github.com/z7413130-a11y/MyWave/archive/refs/heads/main.zip). Инструкции ниже предполагают, что архив `MyWave-main.zip` лежит в папке загрузок. Если он сохранён в другом месте, укажите его полный путь в команде. Достаточно четырёх файлов приложения. Команда `spicetify -c` показывает фактический путь к настройкам Spicetify, рядом с которыми создаётся папка `CustomApps`.

### Windows

1. Установите Spicetify в PowerShell. Если Spicetify уже установлен и применён к Spotify, переходите к шагу 2.

   ```powershell
   iwr -useb https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex
   ```

   При необходимости откройте новое окно PowerShell. Затем выполните `spicetify backup apply`, чтобы подготовить Spotify.
2. Распакуйте четыре файла в `%APPDATA%\spicetify\CustomApps\my-wave`. Следующие команды определяют путь автоматически.

   ```powershell
   $zip = Join-Path $env:USERPROFILE 'Downloads\MyWave-main.zip'
   $stage = Join-Path ([System.IO.Path]::GetTempPath()) ('MyWave-' + [guid]::NewGuid())
   $configDir = Split-Path -Parent (spicetify -c)
   $appDir = Join-Path $configDir 'CustomApps\my-wave'
   Expand-Archive -LiteralPath $zip -DestinationPath $stage -ErrorAction Stop
   New-Item -ItemType Directory -Force -Path $appDir -ErrorAction Stop | Out-Null
   $source = Join-Path $stage 'MyWave-main'
   'index.js', 'extension.js', 'style.css', 'manifest.json' | ForEach-Object {
       Copy-Item -LiteralPath (Join-Path $source $_) -Destination $appDir -Force -ErrorAction Stop
   }
   ```

3. Зарегистрируйте приложение.

   ```powershell
   spicetify config custom_apps my-wave
   ```

4. Примените изменения и откройте Spotify. Пункт **MyWave** появится в боковой панели.

   ```powershell
   Stop-Process -Name Spotify -Force -ErrorAction SilentlyContinue
   spicetify apply
   ```


**Обновить.** Скачайте свежий ZIP, повторите шаг 2 и примените изменения из шага 4.

**Удалить.** Выполните `spicetify config custom_apps my-wave-`, примените изменения из шага 4 и подтвердите удаление папки приложения.
```powershell
$appDir = Join-Path (Split-Path -Parent (spicetify -c)) 'CustomApps\my-wave'
Remove-Item -LiteralPath $appDir -Recurse -Confirm
```

### macOS

1. Установите Spicetify в Terminal. Если Spicetify уже установлен и применён, переходите к шагу 2.

   ```bash
   curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/install.sh | sh
   ```

   Если команда `spicetify` ещё недоступна, откройте новое окно Terminal. Выполните `spicetify backup apply`.
2. Распакуйте четыре файла в `~/.config/spicetify/CustomApps/my-wave`. Команды определяют фактический путь по конфигурации.

   ```bash
   archive="$HOME/Downloads/MyWave-main.zip"
   app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
   mkdir -p "$app_dir" &&
     unzip -jo "$archive" 'MyWave-main/index.js' 'MyWave-main/extension.js' \
       'MyWave-main/style.css' 'MyWave-main/manifest.json' -d "$app_dir"
   ```

3. Закройте Spotify через **⌘Q**, зарегистрируйте приложение и примените изменения.

   ```bash
   spicetify config custom_apps my-wave
   spicetify apply
   ```

4. Откройте Spotify и выберите **MyWave** в боковой панели.

**Обновить.** Скачайте свежий ZIP, повторите шаг 2, полностью закройте Spotify и выполните `spicetify apply`.

**Удалить.** Закройте Spotify, отключите MyWave и подтвердите удаление его папки.
```bash
spicetify config custom_apps my-wave-
spicetify apply
app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
rm -r -i "$app_dir"
```

### Linux

1. Установите Spicetify в Terminal. Если Spicetify уже установлен и применён, переходите к шагу 2.

   ```bash
   curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/install.sh | sh
   ```

   При необходимости откройте новое окно Terminal. Выполните `spicetify backup apply`. Если Spotify установлен как Flatpak, сначала выполните [настройку Flatpak из документации Spicetify](https://spicetify.app/docs/getting-started#before-first-run).
2. Распакуйте четыре файла в `~/.config/spicetify/CustomApps/my-wave`. Если браузер скачал ZIP в локализованную папку, измените значение `archive`.

   ```bash
   archive="$HOME/Downloads/MyWave-main.zip"
   app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
   mkdir -p "$app_dir" &&
     unzip -jo "$archive" 'MyWave-main/index.js' 'MyWave-main/extension.js' \
       'MyWave-main/style.css' 'MyWave-main/manifest.json' -d "$app_dir"
   ```

3. Полностью завершите Spotify, зарегистрируйте приложение и примените изменения.

   ```bash
   spicetify config custom_apps my-wave
   spicetify apply
   ```

4. Откройте Spotify и выберите **MyWave** в боковой панели.

**Обновить.** Скачайте свежий ZIP, повторите шаг 2, завершите Spotify и выполните `spicetify apply`.

**Удалить.** Закройте Spotify, отключите MyWave и подтвердите удаление его папки.
```bash
spicetify config custom_apps my-wave-
spicetify apply
app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
rm -r -i "$app_dir"
```

## Обновление и ИИ

**Обновления.** В настройках Spotify → MyWave можно указать `z7413130-a11y/MyWave` и включить автоматическую проверку. Она показывает доступность новой версии. Для установки через дополнительный [скрипт Windows](./Update-MyWave.ps1) нужен опубликованный GitHub Release с совместимым ZIP. Текущую версию скачивайте из [ветки main](https://github.com/z7413130-a11y/MyWave/archive/refs/heads/main.zip).

**ИИ и данные.** В настройках Spotify → MyWave выберите **MyWave AI Beta**, укажите провайдера, совместимую модель и API-ключ, если он требуется. В зависимости от режима провайдер может получить текст запроса, названия треков и исполнителей, жанры и параметры подбора. Ключ хранится локально без шифрования. Подробности и история изменений приведены в [технических заметках](./README.txt).

## Распространённые проблемы

| Проблема | Что проверить |
| --- | --- |
| **MyWave не появился в боковой панели** | Выполните `spicetify -c`. Убедитесь, что четыре файла лежат прямо в `CustomApps/my-wave`. Выполните `spicetify config custom_apps my-wave`, закройте Spotify и примените изменения. |
| **Spicetify слетел после обновления Spotify** | Закройте Spotify и выполните `spicetify backup apply`. При ошибке совместимости обновите Spicetify способом, соответствующим вашей установке. [Документация Spicetify](https://spicetify.app/docs/getting-started#updating) |
| **Мини-волна не открывается или тема отображается некорректно** | Проверьте версии Spotify и Spicetify. Для диагностики воспроизведите проблему со стандартным оформлением Spotify. |
| **ИИ выдаёт ошибку или не находит треки** | Проверьте провайдера, модель, ключ и подключение. Точность подбора зависит от доступности каталога Spotify и заполненности метаданных. Для диагностики переключитесь на обычный режим. |

## Сообщить об ошибке

1. Проверьте [существующие Issues](https://github.com/z7413130-a11y/MyWave/issues) и [откройте новый Issue](https://github.com/z7413130-a11y/MyWave/issues/new), если такой ошибки ещё нет.
2. Укажите версию MyWave, ОС, версии Spotify и Spicetify (`spicetify -v`), активную тему и другие модификации, если они влияют на воспроизведение ошибки.
3. Добавьте шаги воспроизведения, ожидаемый и фактический результат. Если есть сообщение об ошибке или скриншот, приложите его после удаления ключей API, токенов и личных данных.

## Лицензия

[MIT](./LICENSE)
