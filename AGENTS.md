# Hackathon and project rules

## HACKATHON RULES
- Individual participation, one project submission.
- Flutter only for the app. Serverpod must be the backend (APIs and database), deployed on Serverpod Cloud. Projects not deployed there are rejected.
- Submission window is 20-26 Dec 2026. All work must be built within it.
- Keep exactly the template's architecture: `hello_serverpod_server`, `hello_serverpod_client`, `hello_serverpod_flutter`. Do not rename or restructure these packages or move files between them.
- The organizer confirmed external APIs are allowed (SerpApi for internships, an LLM API, a speech API), but Serverpod must stay the core of the project. Every feature must flow through Serverpod endpoints, the Serverpod database or Serverpod auth.

## PROJECT: InternZ! ("Land your first internship on skills, not CGPA")
- Flow: Splash -> 3 onboarding slides -> Sign up / Log in -> Profile Setup (new users only, bottom nav hidden until done) -> Home. Bottom nav: Home, Feed, Train, Profile.
- Auth: start with Serverpod's own email and password authentication, with users stored in the Serverpod Postgres database. Google sign-in through Firebase is an optional later step that the user will request separately. Do NOT add Firebase now. Before implementing auth, check the Serverpod docs for the auth module that fits Serverpod 4.2.0, tell the user the plan, and wait for approval.
- Internship data comes from SerpApi (Google Jobs). It is called only from the Serverpod server and cached in Postgres. The deployed plan is Starter, which has future calls DISABLED, so do not use scheduled future calls. Instead, the feed endpoint serves cached rows from Postgres and refreshes them from SerpApi only when the cache is older than a few hours. The Flutter app never calls SerpApi.
- Train: voice mock interviews, with questions generated from the real job listing and LLM scoring done on the server. Text to speech uses `flutter_tts`. Speech to text uses on-device `speech_to_text` first.
- There is NO CGPA field anywhere.
- App display name is "InternZ!" in UI text, app title and README. Never use "!" in package names, folders, repo names or the Serverpod project ID (`internz-yashwanth`).

## TECHNICAL RULES
- Follow AGENTS.md: use the serverpod MCP tools, never edit generated code (`hello_serverpod_server/lib/src/generated` and the whole `hello_serverpod_client` package), and run the checklist after changes.
- Change `.spy.yaml` models and endpoints, then let code generation run. Create migrations for database changes.
- Follow the existing `Idea` model, `IdeaEndpoint` and Flutter screen pattern.
- Keep the backend fast: paginate list endpoints, add indexes on searched columns, precompute match scores, cache hot reads, and never block a user request on a slow external API when cached data exists.
- Secrets (SerpApi key, LLM key, speech key, tokens) must never be committed, hard-coded or placed in the Flutter app. Store them with `scloud password set` and read them on the server with `session.serverpod.getPassword`. Never print secrets in logs or chat.
- Design follows the Google Stitch project "InternZ Internship App UI": dark theme only, background `#0A0A0A`, surface `#171717`, border `#262626`, lime `#C6FF3D` for primary actions and match %, violet `#7C5CFF` only for AI and voice features, text on lime is always `#0A0A0A`. Use one shared theme file, not hard-coded colors.
- Do not push to GitHub, deploy to Serverpod Cloud, or run any `scloud` command unless explicitly asked. The user runs deploys and pushes themselves.
- Do NOT start building any screens or features yet. Wait until the user confirms the Google Stitch MCP connection and tells you which screen to build first. For every screen built later, read its design from Stitch first and match it exactly.
- Work one screen or feature at a time. Before large changes, state your plan and wait for approval.

# Flutter & Serverpod project

This project is a Flutter app (frontend) backed by a Serverpod server (backend). Always build the app's backend with Serverpod.

The server and Flutter app run under the Serverpod runner, a background process per server package. The user attaches to it with `serverpod start`. There is no need to check if the server is running: make the changes and call the `serverpod` MCP tools as needed. If the server is not running, an informative error message will be received from the MCP server. Then call `tail_runner_logs` to learn whether it is still starting or why it stopped. If nothing is running, start it with `serverpod runner start` in `hello_serverpod_server`, which returns once the server is up and leaves it running for the user to attach to. If it fails, fix the cause it reports (a build error, a port held by another process, Docker) instead of retrying; only a `serverpod runner start` your shell killed on a timeout is run again, since the runner keeps starting. Flutter apps declared with `auto_launch` launch once the user attaches; launch any app before that with the MCP tool `spawn_flutter_app`. Leave the runner running, and run `serverpod runner stop` only when asked.

While running, the runner watches for file changes to run incremental code generation and hot reload both the server and the Flutter app. `serverpod runner status` prints its state and the server addresses, which are not always the configured ports when another Serverpod runner on the machine holds them.

Calling `serverpod generate` directly is not needed, but might be useful to troubleshoot when an incremental generation fails.

ALWAYS use the MCP server instead of the command line for the tasks below. The `serverpod runner` commands are the exception: they manage the stack itself. Use the MCP server to:

- `tail_server_logs` to read logs from the server.
- `tail_runner_logs` to read the output of the runner itself (code generation, compilation, Docker, raw server output). The only tool that also works while the server is starting or after it stopped.
- `tail_flutter_logs` to read the raw stdout/stderr of the Flutter app.
- `hot_reload` / `hot_restart` to reload or restart the server and the Flutter app. ALWAYS call `hot_restart` after doing changes in the Flutter app that may not work with normal hot reload (which is automatically applied).
- `spawn_flutter_app` to start a Flutter app declared under `serverpod: flutter_apps:` in the server `pubspec.yaml`.
- `get_flutter_app_dtd` (Dart tooling daemon) for connecting to the app through the `dart` MCP.

NEVER edit generated code. The server's `lib/src/generated/` directory and the whole `hello_serverpod_client` package are rewritten by the code generator. Change the `.spy.yaml` models, the endpoints, or `lib/server.dart` instead.

Only when the MCP is not available or `serverpod runner start` cannot bring the server up, fall back to the CLI in the server package:

- `serverpod generate` to regenerate the client and the generated server code.

Checklist after doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `hello_serverpod_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.

IMPORTANT: After building the first version of the app, update this AGENTS.md file with information about the app we're building. KEEP the info about the MCP server and the checklist. Remove this paragraph.
