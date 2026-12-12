MyWave 0.9.9 AI Beta

INSTALL / УСТАНОВКА — Windows, macOS, Linux
One package for all desktop platforms. Use a compatible Spotify/Spicetify version.
Run `spicetify -c` to find config-xpui.ini. In that directory, the app is installed
under CustomApps/my-wave. Default paths:
Windows: %APPDATA%\spicetify\CustomApps\my-wave
macOS/Linux: ~/.config/spicetify/CustomApps/my-wave
Copy index.js, extension.js, manifest.json, style.css into my-wave.
For first installation only, run `spicetify config custom_apps my-wave`.
Close Spotify and run `spicetify apply`. For macOS/Linux, the optional local installer
`bash Install-MyWave.sh` locates your actual configuration, backs up files, and applies
Spicetify. Run from a separate extracted release directory, not the installed folder.
On Windows the existing optional GitHub updater remains available.
The local Windows bass helper is not used on other operating systems; Spotify audio
analysis and the existing free motion are available when supported by the client.

PROFILES / ПРОФИЛИ
Legacy unscoped MyWave data is copied once to the first recognized Spotify account.
Original data is retained. New settings, learning memory, discovery history, catalog,
daily direction and usage are scoped to Spotify's account identifier.
If Spotify changes account in the same client, MyWave reloads the client to prevent
cross-account writes. No account data is sent to GitHub by the updater.

DAILY WAVE / ВОЛНА ДНЯ
A daily artist/genre direction is picked from available personalized card data;
if not available, personal wave is offered. Track selection uses the existing engine.
Statistics begin with 0.7.0 and measure actual playback time while a wave is active.
Detailed statistics begin with 0.7.2.12; unique tracks/artists refer to observed MyWave listening only.
Genre shares are approximate, based on known artist metadata, with unknown coverage shown.
Wave sessions and liked tracks reflect observed transitions, not complete Spotify account history.

UPDATES / ОБНОВЛЕНИЯ
No repository is configured by default. In Spotify Settings → My Wave, enter the trusted public
GitHub owner/repository, save it and enable automatic checking if desired.
The in-app checker only displays availability. To install on Windows, run from the
folder containing the updater:
powershell -NoProfile -File .\Update-MyWave.ps1 -Repository owner/repository
Replace owner/repository with the actual trusted project repository. To check only,
add -CheckOnly. Installation asks for confirmation, verifies the release ZIP digest,
backs up existing app files, applies Spicetify and rolls back on application failure.
Only official trusted release sources should be used. No repository has been published
or configured by this package.

LANGUAGE / ЯЗЫК
MyWave follows the interface language selected in Spotify Settings → Language after Spotify restarts.
Russian and English are supported; other Spotify languages use English. The static custom-app
manifest label and some diagnostics may remain Russian. Music language filters are independent.

RECOMMENDATIONS / РЕКОМЕНДАЦИИ
Language filters prioritize explicit metadata and use narrow track/album/genre or actual playlist context as a probabilistic fallback. Known vocal tracks are rejected in instrumental mode. A search phrase alone is not evidence. Instrumentalness >= 0.90 and contextual matches are predictions, not guarantees. Spotify audio features and internal lyrics metadata
may be unavailable; missing lyrics never prove that a track is instrumental. No external
metadata provider is contacted. Mood/activity use audio features when available and playlist/genre
context otherwise. Popular mode prioritizes measured popularity and uses actual chart playlist context when it is missing; lower-popularity or unverified matches are approximate fallback. Russian language fallback may use playlist context or distinctive words in available lyrics; it is not guaranteed. Existing Spotify/manual queue
items and the current track are not guaranteed to match newly selected filters.

0.7.3.3: Spotify-style hero controls, separate play/pause button and removable active preference chips. Wave visualization and recommendation engine unchanged.

0.7.3.4: monochrome filter icons and independent 200 ms tune panel reveal; no liquid morph.

0.7.3.5: stable hero play button size and smooth play/pause label and icon transition.

0.7.3.7: matching hero action sizes and dark playback-source pills.

0.7.3.8: white Spotify-style Tune button; layout and behavior unchanged.

0.7.3.10: header follows the available pane width with fixed side insets.

0.7.3.11: increase spacing before the lower sections from 26 to 64 px.

0.7.3.12: Done starts a different matching track once ready; queue cleanup retries using exact owned UIDs and checks confirmation. Manual entries are preserved.

0.7.3.13: Move the static waveform icon to the right of the page heading.

0.7.3.14: Round icon-only hero playback button with animated play/pause transitions.

0.7.3.20: Spotify DJ recognized from native playback context metadata or known DJ URI. MyWave stops its own wave and shows DJ without changing the native DJ queue.


0.8.0 AI Beta — optional prompt-to-search recommendation mode.
Open Spotify Settings > My Wave > Recommendation engine. Select MyWave AI Beta, provider, a compatible chat model ID, API key and, for local/custom providers, base URL. Save and test the connection. For Ollama/LM Studio use a compatible local chat completions endpoint. Enter your music request on the MyWave page and submit with the arrow (or Enter). The standard mode is the default and does not call any AI API. Settings changes apply on the next personal wave launch.
Only the user's typed request (or a generic request when empty) and a fixed instruction are sent to the configured AI provider. Spotify credentials, catalog data, playback and listening history are not sent. The model returns a validated search plan; the existing local engine searches Spotify, verifies filters where possible and manages playback. Avoid/prefer terms use available metadata, not actual instrument recognition; matches cannot be guaranteed. Explicit non-default manual filters override AI defaults. Other wave types and Spotify DJ retain the existing logic.
The API key is persisted in localStorage, scoped to the Spotify account, provider and exact API endpoint. It is restored after restarting Spotify. It is NOT encrypted or protected by an OS credential vault. Other extensions with access to local storage can read it; use a restricted key and trusted provider. Clear key removes the credential for the current provider and endpoint. No actual key is included in the archive. AI settings save on change; a missing model still prevents API requests. Provider/model availability, billing, CORS/CSP, network and local server configuration may affect connectivity. No Spotify token is sent to AI endpoints. When enabled, fallback to the ordinary algorithm is indicated in the status. Disable fallback if you do not want ordinary recommendations after a provider failure.
Validation: JS syntax, mocked AI requests and local ranking tests. Real Spotify client and live provider connections not tested.

0.8.1 AI Beta — explicit music requests take precedence over saved filters for the AI session (saved settings unchanged). Named recordings are resolved locally using exact title and artist; uncertain matches stop instead of substituting unrelated songs. Track launches in AI mode request a generic similarity policy, with bounded weights and distance thresholds; no selected track metadata is sent. The local track radio engine applies this policy to the actual anchor on launch and refill. Typed anchor requests use the same local track engine plus the request's filters. Explicit requests do not silently fall back to unrelated personal music. Provider errors, search stages and no matches are distinguished. Real Spotify client and live providers not tested.

0.8.2 AI Beta — persistent AI settings and API credentials; key is independent of model changes and isolated by profile/provider/API endpoint.

0.8.3 AI Beta — round AI toggle to the right of Tune, animated collapsed prompt, one status message. Explicit AI search resolves suggested song/artist pairs against Spotify, searches new phrases from page zero and retains familiar matching tracks when there are too few discoveries. No changes to ordinary recommendation, queue or playback algorithms. Catalog availability and metadata verification still depend on Spotify.

0.8.4 AI Beta — track-context AI uses the exact selected recording and ordinary seed-radio ranking. AI can only refine the final two positions with close, equally or better supported candidates already accepted locally; the first two local matches are protected. Unrecognized or ambiguous model suggestions are ignored. On provider failure, the existing fallback setting controls standard matching. Track-context AI sends the reference title/artist and up to 16 local candidate titles/artists to the configured provider, not Spotify IDs, account, credentials or listening history. This supersedes the earlier generic track-policy description. Typed AI search, ordinary mode, queue and playback remain unchanged.

0.8.5 AI Beta — visual status and notification layer: compact wave labels, actual search stages, independent animated notifications with expandable details, and quiet background refills. Recommendation, AI matching, queue and playback logic unchanged.

0.8.6 AI Beta — compact inline Spotify-style notifications directly beneath the wave controls, with animated expansion and collapse. No floating corner notices. Error details and notification timeouts retained; recommendation and playback algorithms unchanged.

0.8.7 AI Beta — AI-curated daily wave, genre and artist shelves with verified Spotify related artists, shared account-scoped cache and optional standard fallback. AI reviews card-based wave candidates without changing normal mode or layout. Artist names, genre tags and selected wave preferences are sent to the configured AI provider; no Spotify tokens or account identifiers.

0.8.8 AI Beta — AI-only shortcuts in the favorite artists shelf: similar artist, new discovery, your style. Uses ranked Spotify shelf candidates; no changes to the wave engine.

0.8.9 AI Beta — restored the original 0.8.6 favorite-artist shelf and retained AI-assisted artist-wave launch when AI is enabled. AI daily and genre recommendations retained. AI composer focus outline removed, send button changed to white.

0.8.10 AI Beta — genre statistics reuse artist-specific Spotify metadata and the existing MusicBrainz fallback (public Spotify artist URL only). Old name-only records can be resolved by exact unique Spotify match; new records retain a representative track URI. Missing data remains unknown; no fabricated genre percentages.

0.8.11 AI Beta — removes six explanatory captions from advanced settings and listening statistics; no changes to playback, AI, statistics or recommendations.

0.8.12 AI Beta — restores confirmed active wave origin, AI plan and playback history after Spotify restart; never starts playback during restoration.

0.9.0 AI Beta — MyWave Mini: native Spicetify right panel and Playbar button. The existing UI is shared by the full page and mini panel; one presentation mounts at a time. Native panel support depends on installed Spotify/Spicetify. Opening or closing does not start playback. Account-scoped open state and observed panel width.

0.9.2 AI Beta — Mini prefers the native Panel API when it mounts successfully, otherwise uses an integrated resizable right-side host. Existing Spotify sidebar is hidden only while the fallback is open; closing restores it. No changes to playback or recommendation engine.

0.9.3 AI Beta - Spotify Green library shortcut tile, dark waveform; no behavior changes.

0.9.4 AI Beta — Cross-platform desktop compatibility. Mini initialization no longer
requires the Playbar API. Native player button preferred; compatible DOM fallback if
it does not mount, with automatic recovery on player rerender. Native panel preferred;
resizable fallback detects additional layout slots and measures the original layout
before reserving space. Optional Windows-only bass helper disabled on macOS/Linux;
regular animation retained. No changes to recommendation, AI, queue or playback engine.
Runtime compatibility depends on the installed client; real Spotify clients not tested.

0.9.5 AI Beta — mutually exclusive Mini and Spotify Now Playing sidebar. Native panel state, cover toggle, and DOM detection for independent NPV layouts; fallback reuses occupied slot rather than adding a second column. No recommendation, AI, queue or playback changes.

0.9.6 AI Beta — Adaptive Rendering Update
Canvas-based six-cloud visualization with cached soft textures and ring masks.
Automatic quality starts balanced and adjusts to observed frame timing: high
up to 60 FPS / 640 px, balanced up to 45 FPS / 448 px, low up to 30 FPS / 320 px.
Manual quality is in Spotify Settings > MyWave > Appearance and animation.
The old Performance mode still freezes motion. Leave it off to test adaptive motion.
Rendering sleeps when hidden/offscreen and after motion settles on pause.
The canvas approximates the original CSS cloud shape; exact pixel parity is not guaranteed.
No changes to recommendation, AI, queue, playback, statistics or sidebar switching.


0.9.8 AI Beta — Adaptive Themes
MyWave inherits active Spicetify / Spotify CSS tokens, without theme-specific presets.
The main page and native mini panel are transparent; fullscreen and fallback panels use theme surfaces.
Themes that replace the Spotify DOM or force their own styles may require compatibility fixes.

0.9.9 AI Beta — Rendering optimization
- Bounded Canvas edge compositing; no large animated CSS mask.
- Pulse transform updated only on rendered frames.
- Rendering continues during scrolling while the wave is visible; offscreen rendering still sleeps.
- Auto quality can use 240px/24 FPS or 192px/20 FPS on slow devices. Manual quality settings are unchanged.
- Recommendation, playback, AI, dislike and theme logic remain unchanged.
