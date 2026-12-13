<p align="center">
  <img src="./assets/mywave-icon.jpg" width="104" alt="MyWave logo">
</p>

<h1 align="center">MyWave</h1>

<p align="center"><strong>Your personal music wave inside Spotify</strong></p>

<p align="center">
  <a href="https://github.com/z7413130-a11y/MyWave/releases"><img alt="MyWave 0.9.9 AI Beta" src="https://img.shields.io/badge/MyWave-0.9.9%20AI%20Beta-1DB954?style=flat-square"></a>
  <a href="./LICENSE"><img alt="MIT" src="https://img.shields.io/badge/License-MIT-1DB954?style=flat-square"></a>
  <a href="#installation"><img alt="Windows, macOS, Linux" src="https://img.shields.io/badge/Desktop-Windows%20%7C%20macOS%20%7C%20Linux-292929?style=flat-square"></a>
  <a href="https://spicetify.app/docs/customization/custom-apps"><img alt="Spicetify Custom App" src="https://img.shields.io/badge/Spicetify-Custom%20App-1DB954?style=flat-square"></a>
</p>

<p align="center">
  <a href="https://github.com/z7413130-a11y/MyWave/releases"><strong>Releases</strong></a>
  · <a href="#installation">Installation</a>
  · <a href="https://github.com/z7413130-a11y/MyWave/issues">Report a bug</a>
  · <a href="./README.md">Русский</a>
</p>

MyWave adds a dedicated music wave page to Spotify desktop. Start a personalized mix, use a track or playlist as a starting point, or tune recommendations to a mood or activity. Control the wave from its main page or Spotify’s right panel.

<p align="center">
  <a href="./assets/personal-wave.png"><img src="./assets/personal-wave.png" width="860" alt="Personal wave in Spotify"></a>
</p>

<table>
  <tr>
    <td width="50%" align="center"><a href="./assets/track-wave.png"><img src="./assets/track-wave.png" width="420" alt="Wave based on a track"></a></td>
    <td width="50%" align="center"><a href="./assets/paused-wave.png"><img src="./assets/paused-wave.png" width="420" alt="Wave paused"></a></td>
  </tr>
  <tr>
    <td align="center">Wave based on a track</td>
    <td align="center">Wave paused</td>
  </tr>
</table>

<table>
  <tr>
    <td width="72%" align="center"><a href="./assets/recommendations.png"><img src="./assets/recommendations.png" width="620" alt="Wave of the Day, genres, and favorite artists"></a></td>
    <td width="28%" align="center"><a href="./assets/mini-wave.png"><img src="./assets/mini-wave.png" width="190" alt="MyWave Mini in Spotify’s right panel"></a></td>
  </tr>
  <tr>
    <td align="center">Wave of the Day, genres, and favorite artists</td>
    <td align="center">MyWave Mini in Spotify’s right panel</td>
  </tr>
</table>

## Features

| Feature | How it works |
| --- | --- |
| Personal recommendations | MyWave uses your music preferences and selected filters. Explore the Wave of the Day, genre collections, and suggestions inspired by your favorite artists. |
| MyWave AI Beta | Describe the music you want to hear. In AI mode, MyWave uses your chosen model and searches the Spotify catalog for tracks. Standard mode works without an API key. |
| Dynamic wave animation | The canvas visualization can pick up colors from the current track’s artwork. |
| Likes and dislikes | MyWave takes Spotify likes into account. Its dislike button sits next to Spotify’s save control, affects future recommendations, and can be toggled off. |
| Listening statistics | See time listened, sessions, unique tracks, and artists observed during MyWave playback. |
| MyWave Mini and fullscreen | Open the wave in Spotify’s right panel or take the visualization fullscreen. |
| Spicetify themes | MyWave automatically inherits colors from the active theme. |
| Adaptive rendering | Automatic quality adjusts canvas resolution and frame rate to your device. Rendering pauses when the wave is out of view. |
| Update checks | MyWave can check GitHub Releases automatically and notify you of a new version. See [Updates and AI](#updates-and-ai) for installation details. |

## Installation

Use Spotify desktop with a compatible Spicetify version. On a fresh Spotify installation, open Spotify and sign in once to create its preferences, then quit Spotify completely.

[Download the current ZIP](https://github.com/z7413130-a11y/MyWave/archive/refs/heads/main.zip). The commands assume `MyWave-main.zip` is in your downloads folder. If it is elsewhere, use its full path. The app requires four files. Run `spicetify -c` to find the active Spicetify configuration. The `CustomApps` folder belongs next to that file.

### Windows

1. Install Spicetify in PowerShell. If it is already installed and applied, skip to step 2.

   ```powershell
   iwr -useb https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex
   ```

   Open a new PowerShell window if needed, then run `spicetify backup apply`.
2. Extract the four app files to `%APPDATA%\spicetify\CustomApps\my-wave`. These commands detect the actual configuration path.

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

3. Register MyWave.

   ```powershell
   spicetify config custom_apps my-wave
   ```

4. Apply the changes and open Spotify. Select **MyWave** in the sidebar.

   ```powershell
   Stop-Process -Name Spotify -Force -ErrorAction SilentlyContinue
   spicetify apply
   ```


**Update.** Download the latest ZIP, repeat step 2, then apply the changes from step 4.

**Uninstall.** Run `spicetify config custom_apps my-wave-`, apply the changes from step 4, then confirm removal of the app folder.
```powershell
$appDir = Join-Path (Split-Path -Parent (spicetify -c)) 'CustomApps\my-wave'
Remove-Item -LiteralPath $appDir -Recurse -Confirm
```

### macOS

1. Install Spicetify in Terminal. If it is already installed and applied, skip to step 2.

   ```bash
   curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/install.sh | sh
   ```

   Open a new Terminal window if needed, then run `spicetify backup apply`.
2. Extract the four app files to `~/.config/spicetify/CustomApps/my-wave`. These commands detect the actual configuration path.

   ```bash
   archive="$HOME/Downloads/MyWave-main.zip"
   app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
   mkdir -p "$app_dir" &&
     unzip -jo "$archive" 'MyWave-main/index.js' 'MyWave-main/extension.js' \
       'MyWave-main/style.css' 'MyWave-main/manifest.json' -d "$app_dir"
   ```

3. Quit Spotify with **⌘Q**, register MyWave, and apply the changes.

   ```bash
   spicetify config custom_apps my-wave
   spicetify apply
   ```

4. Open Spotify and select **MyWave** in the sidebar.

**Update.** Download the latest ZIP, repeat step 2, quit Spotify completely, and run `spicetify apply`.

**Uninstall.** Quit Spotify, disable MyWave, and confirm removal of its folder.
```bash
spicetify config custom_apps my-wave-
spicetify apply
app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
rm -r -i "$app_dir"
```

### Linux

1. Install Spicetify in Terminal. If it is already installed and applied, skip to step 2.

   ```bash
   curl -fsSL https://raw.githubusercontent.com/spicetify/cli/main/install.sh | sh
   ```

   Open a new Terminal window if needed, then run `spicetify backup apply`. For Spotify installed via Flatpak, follow the [Spicetify Flatpak setup](https://spicetify.app/docs/getting-started#before-first-run) before applying.
2. Extract the four app files to `~/.config/spicetify/CustomApps/my-wave`. If your downloads folder has a different name, set `archive` to the correct path.

   ```bash
   archive="$HOME/Downloads/MyWave-main.zip"
   app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
   mkdir -p "$app_dir" &&
     unzip -jo "$archive" 'MyWave-main/index.js' 'MyWave-main/extension.js' \
       'MyWave-main/style.css' 'MyWave-main/manifest.json' -d "$app_dir"
   ```

3. Quit Spotify completely, register MyWave, and apply the changes.

   ```bash
   spicetify config custom_apps my-wave
   spicetify apply
   ```

4. Open Spotify and select **MyWave** in the sidebar.

**Update.** Download the latest ZIP, repeat step 2, quit Spotify, and run `spicetify apply`.

**Uninstall.** Quit Spotify, disable MyWave, and confirm removal of its folder.
```bash
spicetify config custom_apps my-wave-
spicetify apply
app_dir="$(dirname "$(spicetify -c)")/CustomApps/my-wave"
rm -r -i "$app_dir"
```

## Updates and AI

**Updates.** In Spotify Settings → MyWave, enter `z7413130-a11y/MyWave` and enable automatic checks if desired. The checker reports when a newer version is available. The optional [Windows updater](./Update-MyWave.ps1) needs a published GitHub Release with a compatible ZIP asset. Download the current version from the [main branch](https://github.com/z7413130-a11y/MyWave/archive/refs/heads/main.zip).

**AI and data.** In Spotify Settings → MyWave, select **MyWave AI Beta**, choose a provider and compatible model, and enter an API key if required. Depending on the mode, the provider may receive your prompt, track and artist names, genres, and wave preferences. Your API key is stored locally without encryption. See the [technical notes](./README.txt) for details and version history.

## Troubleshooting

| Problem | What to check |
| --- | --- |
| **MyWave is missing from the sidebar** | Run `spicetify -c` and check that all four files are directly inside `CustomApps/my-wave`. Run `spicetify config custom_apps my-wave`, quit Spotify, and apply the changes. |
| **Spicetify disappeared after a Spotify update** | Quit Spotify and run `spicetify backup apply`. For compatibility errors, update Spicetify using the method you originally installed it with. [Spicetify documentation](https://spicetify.app/docs/getting-started#updating) |
| **MyWave Mini fails to open or the theme looks wrong** | Check your Spotify and Spicetify versions. Reproduce the issue using Spotify’s default appearance to isolate the theme. |
| **AI returns an error or cannot find tracks** | Verify the provider, model, key, and connection. Results depend on Spotify catalog availability and metadata. Switch to standard mode to help isolate the issue. |

## Report a bug

1. Check [existing issues](https://github.com/z7413130-a11y/MyWave/issues) and [open a new issue](https://github.com/z7413130-a11y/MyWave/issues/new) if the problem is new.
2. Include your MyWave version, OS, Spotify and Spicetify versions (`spicetify -v`), active theme, and any relevant modifications.
3. Give steps to reproduce the issue and describe what you expected and what happened. Attach relevant screenshots or errors after removing API keys, tokens, and personal data.

## License

[MIT](./LICENSE)
