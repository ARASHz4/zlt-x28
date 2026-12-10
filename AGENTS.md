# AGENTS.md (Project Rules / Notes)

This file captures project-specific rules and decisions so future changes stay consistent.

## Project Goal
- Flutter app to manage a ZLT X28 router (web UI style backend).
- Login with router IP + username + password.
- After login, show modem/user status and provide actions/settings calls.

## Router API (Discovered)
- Single endpoint: `POST http://<host>/cgi-bin/http.cgi`
- Request is JSON. The command is selected by `cmd` (integer). Common fields:
  - `cmd` (required)
  - `method` (`"GET"` / `"POST"`) depending on action
  - `sessionId` (string; login flow generates/uses it)
  - `language` (e.g. `EN`)
  - `token` (used by login flow; obtained from `cmd=232`)
- Login flow (from router web JS):
  1. Call `cmd=232` (`GET_NEXT_LOGIN_TIME`) to get `token`
  2. Call `cmd=100` (`LOGIN`) with:
     - `sessionId` = `md5(random)+md5(random)`
     - `username`
     - `passwd` = `sha256(token + password)`
     - `isAutoUpgrade` (e.g. `"0"`)
     - `subcmd` (model/area dependent; default `0` used for now)

## Architecture / Structure (Follow the existing reference project pattern)
Use the same general structure/pattern style as the local reference Flutter project (layered HTTP/model/parse/UI separation):

- `lib/http/`
  - `base_http_client.dart` (base Dio client/setup)
  - `*_api.dart` (router API calls grouped by feature/section; one function per API)
  - `http/models/` (`http_response.dart`, `http_error.dart`) using a sealed response style (`HttpSuccess` / `HttpFailure`)
- `lib/parse_json/`
  - JSON parsing helpers (map raw response to models)
- `lib/models/`
  - typed models (`fromJson`/`toJson`)
- `lib/database/`
  - local storage (SharedPreferences / Hive)
- `lib/views/` and `lib/widgets/`
  - UI
- `lib/extensions.dart`
  - app-wide context extensions/helpers (snackbar/error display, navigation helpers, shared UI utilities)

### UI/Navigation/Error pattern
- Use `BuildContext` extensions from `lib/extensions.dart` for common UI actions instead of repeating raw framework calls:
  - `context.showError(message: ...)` / `context.showError(message: ..., isWarning: true)` for failures/warnings
  - `context.showSnackBar(message: ...)` for success/info feedback
  - `context.navigatorPush(...)`, `context.navigatorPushReplacement(...)`, `context.navigatorPushAndRemoveUntil(...)`, `context.navigatorPop(...)` for navigation
- Prefer these extension helpers across the project for consistency (screens/widgets/dialog actions).
- Keep user-visible error messages clear; when an API returns `HttpFailure`, display `error.displayMessage()`.

### State management (BLoC pattern guidance)
- Prefer this BLoC pattern when adding feature state:
  - `bloc` + `event` + `state` per feature/screen (`*_bloc.dart`, `*_event.dart`, `*_state.dart`)
  - immutable states/events (`Equatable` style when used), state updates via `copyWith()`
  - UI uses `BlocBuilder`/`BlocListener`/`BlocConsumer` and dispatches events via `context.read<...>().add(...)`
- Use Cubit only for simple app-level state when appropriate (theme/locale/bootstrap-style state), but keep the same disciplined pattern.
- Do not mix business logic directly into widgets when the flow is stateful/non-trivial; move it into Bloc/Cubit.

### API calling pattern
- API calls should be separated by function (one function per API/command action).
- Do not mix parsing/network/UI logic in the same place.
- Prefer returning `HttpResponse<T>` (`HttpSuccess` / `HttpFailure`) so callers handle success/failure consistently.
- Do not use one generic response model for all APIs. Each API/response must have its own specific model/class and parser mapping.
- API methods should call Dio directly (e.g. `final http = await dio(); final response = await http.post(...)`) without extra wrapper layers.
- Do not use per-method `try/catch` for Dio calls; transport errors should be normalized by the base client/interceptor into response/error handling.
- Do not pass `sessionId`/`language` into every API method. The base client should load/store session context (like auth context) and API methods should use it automatically. Only pass command-specific parameters.

## Networking / Error Handling (Important)
- Use **Dio** for HTTP.
- Error handling must be proper and returned as structured errors (same pattern as the reference project): do not swallow errors and do not treat failures as normal success.
- HTTP/network/parse failures must return `HttpFailure` with a meaningful `HttpError`.
- Router command failures must also return `HttpFailure` when the router response indicates failure (e.g. `success: false`, auth/session errors like `NO_AUTH` / `LOGIN_TIMEOUT`, or other explicit error payloads). Callers should not need to guess from raw maps.
- `HttpError` should preserve status/context and a readable message (and raw payload/details when useful).
- Router-specific issue: this device can return malformed HTTP headers that break Dart `HttpClient` parsing.
  - Current solution: keep Dio, but use a raw-socket adapter in `base_http_client.dart` to read the response safely.
  - Do not regress to plain `HttpClient` unless this is handled.

## Storage Rules
- **SharedPreferences**: app settings (last host/username, language, theme mode). The router password must never be persisted anywhere (no remember-password feature); it is used only transiently for login.
- **Hive**: user/session data (sessionId, token, auth, user level, raw login response, etc.).
- Do not store secrets in the wrong place.

## UI / App Rules
- Multi-language support is required (EN/FA currently).
- Dark mode support is required (light/dark/system).
- After successful login:
  - save session/user data locally
  - navigate to dashboard
  - show modem/user info and allow actions/settings API calls

## Code Style Preferences
- Never use arrow functions. Use normal functions/methods with block bodies (`{ ... }`) everywhere, including short getters/mappers, callbacks, and HTTP layer methods.
- Keep code organized by responsibility (HTTP / parse / model / storage / UI).
- Keep API command IDs and endpoint constants centralized.

## Dependencies / Versions
- Always check and use the latest available package versions when adding/updating dependencies (unless a compatibility constraint requires otherwise).
- Current key packages: `dio`, `shared_preferences`, `hive`, `hive_flutter`, `flutter_localizations`.

## Notes / Future Requests
- Add future user instructions here (this file should be updated whenever the user gives new project rules/preferences).
- If adding more router settings/actions, expose them as dedicated API functions and (when useful) add typed models/parsers.
- User preference update: do not use arrow functions anywhere in this project; convert existing arrow functions to normal functions.
- User preference update: base HTTP should follow the reference project's structure more closely; no try/catch in each API method, direct Dio post/get calls, and session/language context handled in base client (not passed to every API function).
- User preference update: do not create one generic response model for all responses; create/use a specific model and object for each response.

- User preference update: build a polished, user-friendly UI/UX. Create separate screens for each section/API group that has a different use case (do not put everything into one screen).
- User preference update: every settings form must first load and display the current router value (like the modem's own web panel), pre-fill the editable fields from it, and after Apply re-load from the router so the user sees the new current value. POST bodies preserve the full current config object (minus success/cmd/message meta keys) with only edited fields changed.

## User preference updates (2026-12-10, ongoing)

- Never use `Map<String, dynamic>` for response data in screens, blocs or states. Response data must flow as typed objects: every read API returns a dedicated payload-only model (only that API's own fields — no envelope properties like `success`/`cmd`/`message`/`raw` in the model), states hold those objects, and screens read object fields. Create a new model class whenever specific data from an API is used. "No maps" exceptions are only where the data genuinely is a map at the boundary: form-controller engines seeding from `model.toJson()`, JSON dialog display, and request payloads being built inside the API function itself.
- API setter/command functions must not take `required Map<String, dynamic> data`. Pass the main typed object (or scalar parameters where the payload is a few scalars); conversion to the wire map happens inside the API function (`data.toJson()`), never by callers handing over a pre-built map.
- Parser functions (`lib/parse_json/*_parse_json.dart`, one file per API feature like the API files) take the raw response (`dynamic data`) and do all JSON decoding/parsing themselves; they must be nullable and wrapped in try/catch (debug log on failure). No decoding steps before parsers in the API layer for the parsed payload.
- Success handling lives in the API layer: after parsing, `success` must be checked; `success: false` (or non-true where strict) returns `HttpFailure`/`HttpError` carrying the parsed `CommandResult.message`. Setter/command APIs return `HttpError?` (`null` = success). Use `HttpError.fromJson` directly (no `httpErrorFromResponse` wrapper) and `1000` (never `200`) as the unknown-status fallback for errors.
- Login flow exceptions: inside `AuthApi` (cmd 232/233/100/101) session-expiry notification is suppressed, and the login screen suppresses `SessionGuard` while mounted, so a failed login attempt never triggers a renewal/redirect bounce. Login must verify success (envelope success + sessionId present + no login_fail flags) before saving anything or navigating home.
- Error display everywhere (including login) goes through `context.showError(...)` from `lib/extensions.dart`; no inline error cards or raw `ScaffoldMessenger`/`SnackBar` outside that helper.
- Command ids are never written as raw numbers in code: use the `Cmd` enum (`lib/http/cmd.dart`, entries accessed as `Cmd.<name>.value`). Model class/file names carry no `Response` suffix. Class names must not contain the `Router` prefix.
- Remove API parameters that never change at any call site (hardcode the constant inside the function instead, keeping the same wire payload).
- Each sub-screen is its own widget class in its own file under `lib/views/<feature>/screens/`; shared feature BLoC is provided by HomeShell.
