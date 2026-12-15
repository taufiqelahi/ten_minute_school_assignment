# School Notice (Notice 101)

A calm, scannable notice board on a single screen. Unread notices stand out,
tapping a notice opens it in place and marks it read straight away, and a
failed save rolls back kindly with a Retry snackbar.

**Stack:** Flutter (Dart 3), flutter_riverpod + riverpod_annotation (codegen),
go_router, dio, freezed, easy_localization, shared_preferences.
Mock data only, no real API keys.

## Demo

- Screen recording: [`videos/Assignment_video.mp4`](videos/Assignment_video.mp4)

## Screenshots

| Notices (light) | Notice opened | Notices (dark) |
|:---:|:---:|:---:|
| <img src="screenshots/screen_notice_light.png" width="250"> | <img src="screenshots/screen_notice_opened.png" width="250"> | <img src="screenshots/screen_notice_dark.png" width="250"> |

| Loading | Error | Settings |
|:---:|:---:|:---:|
| <img src="screenshots/screen_loading.png" width="250"> | <img src="screenshots/screen_error.png" width="250"> | <img src="screenshots/screen_settings.png" width="250"> |

## How to run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed, json, riverpod
flutter analyze
dart format .
flutter run
```

Always stop and run again after changing config or assets. Hot reload does not
re-create the mock API.

## Features

- Notices come through a repository from a **Dio mock adapter** backed by a
  local JSON file (12 notices, English and Bangla). The adapter answers
  `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read` and
  `POST /notices/read-all` (plus `/notices/{id}/unread` for swipe).
- **All / Unread** filter chips, category chips, an **unread count badge** and
  pull to refresh.
- **Open in place:** the card expands to show the full text. There is no
  detail screen. Opening marks it read instantly and the badge counts down.
- **Optimistic mark as read and Mark all read** with rollback. If the save
  fails, the item becomes unread again and a snackbar offers Retry. No raw
  error is shown. Double taps are ignored while a save is in flight.
- **Read state survives an app restart** (shared_preferences).
- **Loading** (skeleton), **Empty** and **Error + Retry** states.
- The Unread filter shows "You're all caught up" when nothing is unread.
- Unread is obvious **without colour alone**: bold title, a "New" label with a
  dot, thicker border and a filled icon. Read items fade back.
- Bangla and English (`easy_localization`), no hard-coded user text.
- Light and dark mode. Colours and spacing come from the theme.
- Bonus: swipe to mark read/unread with Undo, and an attachment chip for
  notices that have a link.

## Folder structure

```
lib/
  core/            theme, router, config, localization helper,
                   debug switch, connectivity check, preferences provider
  feature/
    domain/        entities (freezed), repository interface, failures
    data/          DTOs, Dio remote source, local read-state source,
                   mock Dio adapter, repository implementation
    di/            the only place where data is wired to domain
    presentation/  providers (Riverpod codegen), screen, widgets, utils
assets/mock/notices.json
assets/translations/{en,bn}.json
```

Screens never import the data layer. They only use `presentation/providers`
and `domain`.

## How to verify the three states

| State | How to see it |
|---|---|
| Loading | Open the app. The mock GET takes 5 seconds (`AppConfig.loadLatency`) and the skeleton stays visible the whole time. |
| Empty | In `lib/feature/data/mock/mock_notices_adapter.dart`, comment out the line under `// EMPTY STATE` and return an empty list instead (or set `AppConfig.mockReturnsNotices = false`). Stop and run again. |
| Error | Turn off the internet and open the app. Turn it back on and press **Retry**. Or open Settings (tune icon) and switch on **Fail next load**. |
| Rollback | Settings, switch on **Fail next save**, then tap an unread notice. It becomes unread again and the snackbar offers Retry. |

## Key decisions

- **Domain and data are separate.** The UI only knows `Notice`, `NoticeFeed` and
  `NoticesFailure`. Dio errors are mapped to `NetworkFailure`, `ServerFailure`
  or `UnknownFailure`, and each one has its own friendly message.
- **Filtering happens on the client.** The app loads all notices once, so
  optimistic changes apply instantly. A notice opened while the Unread filter
  is on stays visible until the filter changes or the list refreshes. Without
  this the card would vanish the moment it is marked read.
- **Rollback is per item.** A failed save restores only that notice (for Mark
  all, only the notices that were unread before), so other changes are kept.
- **Local storage wins over the mock server.** The mock keeps read flags in
  memory and resets on every start. The repository saves read state locally
  after each successful save and applies it on every fetch.
- **Riverpod auto-retry is turned off**, so a failed load lands in the Error
  state instead of retrying silently.
- **Fixed server clock.** The mock JSON has `server_time`. Relative times
  ("2 h ago", "Yesterday", "Mon") are calculated against it, so the demo looks
  the same on any day. The starter data only had times of day, so I used full
  ISO timestamps.
- **Latency.** The brief says 5 seconds for loads in the States section and
  about half a second in the Mock API section. Loads take 5 s and saves take
  0.6 s (both in `AppConfig`).
- **Debug switch.** A small switch in Settings makes the next load or save fail
  once, so the Error state and the rollback can be shown on demand.

## Problems I hit and fixed

1. **"Couldn't load notices" even with internet.** The generated JSON code read
   keys like `titleEn`, but the JSON uses `title_en`. Parsing threw, and every
   unexpected error showed the "check your connection" message. Fixed with
   `@JsonSerializable(fieldRename: FieldRename.snake)` on the DTOs and a
   `build.yaml`. The error screen now shows the network message only for real
   network failures and a separate message for unexpected errors.
2. **Retry stayed on the error screen on the iPhone simulator.** The
   `connectivity_plus` plugin reported "no connection" even though the Mac had
   internet. I replaced it with a real DNS lookup in `ConnectivityService`.

## How I used AI

I built this project step by step with Claude (claude.ai). I gave it the
assignment brief, and it generated most of the code. I then ran the app on the
iPhone simulator, reviewed the files, reported the bugs I found, and applied
the fixes. Every prompt I sent, in order, is in
[`docs/ai_prompts.md`](docs/ai_prompts.md).