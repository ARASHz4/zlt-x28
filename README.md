# ZLT X28 Manager

A Flutter app for managing **ZLT X28 / X28 PRO** routers over their local web API:
live modem/network status, full settings (Wi‑Fi, mobile network, firewall, radio),
SMS/USSD and phone book, diagnostics, and system configuration — in a
mobile-first, modern UI with English/Persian localization and dark mode.

Repository: <https://github.com/ARASHz4/zlt-x28>

## Features by screen

Navigation is a Material **Drawer** (hamburger menu); every area is its own screen
with its own BLoC. Settings forms always load the **current router values first**,
pre-fill the fields, and re-load from the router after Apply — mirroring the
modem's own web panel.

| Screen | What it covers |
| --- | --- |
| **Login** | Router host/username/password (never stored), EN/FA switch, keyboard focus chain, auto-login from saved session |
| **Overview** | Signal, network type, battery, connection, device/WAN/Wi‑Fi summaries |
| **Network** | Connect/disconnect, WAN/LAN/LTE status, DHCP server + port binding, static IP reservations, multi-DHCP, VLAN, static routes, mobile network (auto-dial, flight mode, LTE/NR carrier aggregation), traffic limit + flow reset, broadband PPPoE WAN, multi-WAN, WAN mode/priority, WAN link detection |
| **Wi-Fi** | 2.4G/5G status, wireless config (master switch, SSIDs, password, auth/cipher, channel), 5G main config, additional SSID slots for both bands, wireless advance (230/231), 5G TPC, WPS (switch + PIN flows), MAC filter |
| **Radio** | Live signal (RSRP/RSRQ/SINR/PCI/EARFCN…), network mode, band lock, cell lock + neighbor scan, manual operator select (incl. PLMN scan list), AT commands, SIM PIN/PUK operations, PLMN lock, network unlock (NCK), network rescan |
| **SMS** | Inbox/outbox lists (open = mark as read, reply/forward, delete, mark-all-read), SMS settings (16), phone book (add/edit/delete), send SMS, USSD |
| **Firewall** | Master switch, DMZ, remote web port, UPnP, DDoS, simple access control, parental master switch, default policies, and rule lists: port forwarding, IP/port filter, MAC filter, port filter, URL filter, IP-MAC binding, speed limit, game traffic |
| **Advance** | Display solution, UE config, NR RSRP threshold, warm/fan control, sleep, SNMP, TR-069, TR-369, portal, OneNET/DM/MQTT platform settings, IP passthrough (+multi), DDNS, SIP ALG, PCI/ECGI lock with scan, antenna status, VPN (generic/GRE/L2TPv3/IPSec/VXLAN), voice/VoIP settings |
| **System** | System/device/version info, mobile data + roaming switches, APN + multi-APN, security (change password/username, language), date/time + DST + client-time sync, service switches (ADB, modem log, Telnet, SSH…), scheduled restart / LED / Wi‑Fi schedule, system log viewer, log settings, network tools (ping/traceroute/tcpdump, remote capture), device self-check, auto-upgrade + FOTA, calibration status, reboot + factory restore |
| **Advanced** | Developer tool: send any raw router command (cmd + method + extra JSON) and view the raw JSON response |
| **Settings / About** | App theme (system/light/dark) and language (EN/FA); about screen with version and app info |

## How it talks to the router

- Single endpoint: `POST http://<host>/cgi-bin/http.cgi` with a JSON body.
  The command is selected by the integer `cmd` field; `method`, `sessionId`
  and `language` come from the session context held by the base HTTP client.
- **Login flow** (discovered from the router's own web UI):
  1. `cmd=232` (`GET_NEXT_LOGIN_TIME`) returns a short-lived `token`.
  2. `cmd=100` (`LOGIN`) with `sessionId = md5(random)+md5(random)` and
     `passwd = sha256(token + password)`.
- **Transport:** Dio with a custom raw-socket adapter in
  `lib/http/base_http_client.dart`. The device returns malformed HTTP headers
  that break Dart's `HttpClient` parser, so responses are read safely over a
  raw socket instead.
- **Errors are structured:** HTTP/network/parse failures and router command
  failures (including `success: false`, `NO_AUTH`, `LOGIN_TIMEOUT`, …) are
  returned as `HttpFailure`/`HttpError`; successes as `HttpSuccess<T>`.
- **Session expiry:** any auth error from any screen clears the stored session
  and redirects to the login page, wiping the navigation stack so the user
  cannot navigate back into the app. The guard re-arms after the next login.
- One API function per router command, grouped by feature in
  `lib/http/*_api.dart` (`AuthApi`, `DeviceApi`, `NetworkApi`, `WifiApi`,
  `SmsApi`, `RadioApi`, `SystemApi`, `FirewallApi`, `AdvanceApi`). Most
  responses share the envelope-only `CommandResult` model in `lib/models/`
  (nullable, try/catch in `fromJson`); setter/command APIs return
  `HttpError?` instead — `null` means success, otherwise the parsed
  command's message is carried in the `HttpError`. Dedicated models exist only where the
  payload is parsed into distinct fields (login, SMS list, PLMN scan, band /
  cell lock, neighbor cells, AT command, network mode, next/reset login
  time), with parsers in `lib/parse_json/`. API methods call Dio directly —
  no per-method try/catch.
- **Full API reference:** [`docs/API.md`](docs/API.md) lists every router
  command with its cmd id, method, Dart function, return model and purpose.

## Architecture & code conventions

Layered structure following the reference-project pattern:

```text
lib/
  main.dart                 # app root, ApplicationCubit, global navigator + session-expiry guard
  extensions.dart           # BuildContext helpers: showError/showSnackBar, navigation
  application/bloc/         # app-level Cubit (theme/locale)
  http/                     # base client, per-feature APIs, session guard, http models
  models/                   # shared CommandResult envelope + models with distinct parsed payload fields
  parse_json/               # raw JSON -> model mapping helpers
  database/                 # SharedPreferences (settings) + Hive (session/user)
  views/<feature>/bloc/     # BLoC + event + state per screen (Equatable, copyWith)
  views/<feature>/screens/  # one widget file per sub-screen; shared feature BLoC provided by HomeShell
  widgets/                  # shared UI (SectionCard, InfoRow, MetricTile, dialogs)
  l10n/                     # EN/FA .arb files + generated localizations
```

- State management: **BLoC pattern** per feature (`*_bloc.dart`, `*_event.dart`,
  `*_state.dart`), immutable states/events updated via `copyWith()`; the UI uses
  `BlocBuilder`/`BlocConsumer` and dispatches via `context.read<...>().add(...)`.
  A Cubit is used only for simple app-level state (theme/locale).
- UI helpers go through `lib/extensions.dart`:
  `context.showError(...)`, `context.showSnackBar(...)`,
  `context.navigatorPush(...)` / `navigatorPushReplacement(...)` /
  `navigatorPushAndRemoveUntil(...)` / `navigatorPop(...)`.
- Mobile-first UI: responsive stacking info rows, collapsible section cards,
  one screen per feature section (drawer sub-screens mirroring the modem
  panel menu), content centered with a max width on large screens.
- Style rules enforced project-wide (see `AGENTS.md`): no arrow functions
  (block bodies everywhere), full `package:zlt_x28/...` imports only.

## Storage

- **SharedPreferences** — app settings: last host/username, language, theme
  mode. The password is **never** saved anywhere (no remember-password
  feature); it is only used transiently for the login request.
- **Hive** — session/user data: sessionId, token, auth level, raw login
  response.

## Requirements

- Flutter with Dart SDK `^3.13.5` (see `pubspec.yaml`).
- The phone/computer running the app must be on the same LAN as the router
  (default host `192.168.70.1`).

Key dependencies: `flutter_bloc`, `equatable`, `dio`, `hive`, `hive_flutter`,
`shared_preferences`, `flutter_localizations`.

## Run

```bash
flutter pub get
flutter run            # pick a device/emulator on the router's network
```

Build a release, e.g.:

```bash
flutter build apk --release     # Android
flutter build ios               # iOS (macOS host + Xcode required)
flutter build macos             # desktop
```

Targets for Android, iOS, macOS, Windows, Linux and Web are scaffolded in this
repository; the app is primarily used on mobile.

## Tests

```bash
flutter analyze
flutter test
```

- `test/widget_test.dart` — login screen renders (with mocked storage).
- `test/session_guard_test.dart` — session-expiry notification semantics.
- `test/<feature>_api_test.dart` — one file per API class. The **read-only**
  checks run against a real router when a session is provided via environment:

  ```bash
  ZLT_SESSION_ID=<your-session-id> ZLT_HOST=192.168.70.1 flutter test test/wifi_api_test.dart
  ```

  Run the router-backed API tests **sequentially**
  (`flutter test --concurrency=1 ...`): the device allows a single session
  and its embedded HTTP server does not handle many concurrent connections
  well, so parallel test files can fail spuriously.

  State-changing/destructive checks are **skipped by default** and only run
  when explicitly enabled, e.g. `ZLT_ALLOW_STATE_CHANGING=true`,
  `ZLT_ALLOW_REBOOT=true`, `ZLT_ALLOW_LOGOUT=true`,
  `ZLT_ALLOW_SMS_SEND=true` (+ `ZLT_SMS_NUMBER`/`ZLT_SMS_TEXT`),
  `ZLT_ALLOW_USSD=true` (+ `ZLT_USSD_CODE`), or login credentials via
  `ZLT_USERNAME`/`ZLT_PASSWORD`. No session ids or passwords are stored in
  this repository.

## Localization & themes

- Languages: **English** and **Persian (FA)** — files in `lib/l10n/*.arb`;
  regenerate with `flutter gen-l10n` after editing.
- Theme: system / light / dark, selectable in the Settings screen.

## Notes & limitations

- The panel protocol (command ids, field names, payload shapes) was extracted
  from the modem's own web UI (its HTML/JS) and verified with live read-only
  requests. Setter endpoints follow the panel's payloads but are not executed
  against a real device by the test suite.
- Intentionally not implemented: firmware file upload (SYS_UPDATE), config
  import/export file transfer, and log/config file downloads (the system log
  itself is viewable in-app as text).
- Telnet (234) and SSH (409) return `LIMITED_ACCESS` on the X28 PRO firmware
  for this account level; eSIM/NFC/mesh/antenna-direction controls are hidden
  or disabled by the panel itself on this model, so the app mirrors that
  (antenna is read-only status).
- Some panel pages do not exist on this firmware (HTTP 404) — e.g. standalone
  IPv6, PPTP page, LTE lock-frequency variants — IPv6 fields are still covered
  via DHCP/broadband/multi-WAN settings.

## Project rules

Development conventions and router API notes are documented in
[`AGENTS.md`](AGENTS.md) — please read it before contributing changes.
