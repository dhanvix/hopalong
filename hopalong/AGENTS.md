# Flutter & Serverpod project — HopAlong

This project is **HopAlong**, a minimal, uncluttered daily car and bike pooling app for campus commuters (Hyderabad / MRCET corridor). The frontend is Flutter and the backend is Serverpod with PostgreSQL.

Visual style rules:
- Light theme: `#F7F8FA` background, `#FFFFFF` cards with `#E8ECF1` borders, `#16202A` primary text, `#667085` secondary text, `#0F766E` calm teal accent, `#E6F4F1` soft mint highlight, `#D97706` amber warnings, `#DC2626` coral-red reserved strictly for SOS.
- Generous whitespace, max 1 primary button per card, and very short text.

Phases 1–7 implemented:
- `AppUser` database model & migration (`genuinityScore` removed; keeps `reliabilityScore` for ride attendance).
- `VerificationRecord` and `OtpSession` models + migration (`phase-2-verification`), plus DTOs `DocumentBadgeItem`, `OtpRequestResponse`, and `UserTrustProfile`. Stores only masked references and status flags (never raw Aadhaar numbers or ID image bytes).
- Phase 3 smart matching models & migration (`phase-3-smart-matching`): `OfferedRoute`, `RouteSegment`, `RecurringRidePlan`, `RelaySeatHold`, `WaitlistEntry`, plus DTOs.
- Phase 4 booking funnel models & migration (`phase-4-booking-funnel`): `RideRequestBatch`, `RideRequest`, `AcceptanceProbability`, live `session.messages` streams, atomic `confirmDriverChoice` & `cancelConfirmedBooking`.
- Phase 5 live trip & safety models & migration (`phase-5-trip-safety`): `TripSession` (`pickupQrSecret` with `scope=serverOnly`), `TripChatMessage`, `SafetyAlert`, `TripCryptoHelper`, and `TripEndpoint`.
- Phase 6 settlements & community models + migration (`phase-6-split-trust-growth`): `CostSplitHelper` (₹14/km car, ₹4.71/km avg bike, +10% platform fee, driver never pays), `CostSplitSettlement`, `FareDispute`, `DriverCancellationEvent`, `CommunityCircle`, `CircleMembership`, `ReferralRedemption`, `UserHabitProfile`, `SettlementEndpoint`, and `CommunityEndpoint`.
- Phase 7 Live GPS/OSM & Instant Demo Checkout (`phase-7-gps-autopay`): `flutter_map` + `latlong2` + `geolocator` (`LiveCorridorMap`, `Use My Real GPS`), `TripEndpoint.updateRealGpsLocation`, `DemoGatewayHelper` (server-only HMAC-SHA256), `DemoCheckoutOrderView`, `createDemoCheckoutOrder`, and `completeAndVerifyDemoPayment`.
- 4-tab Flutter shell (`Ride`, `Drive`, `Circles`, `Profile`) with Chrome/Web drag scrolling, pure-Dart `qr` (`QrCodeView`), `ActiveTripScreen`, `CostSplitSheet`, `BackupSwapSheet`, and upgraded `CirclesTab` (`My Circle · Leaderboard · Streaks`).

Build for multiple users; authentication is already set up in `lib/server.dart` for later phases.

The `serverpod-*` skills cover how to work with Serverpod: start with `serverpod-overview`, which explains the runner, the `serverpod` MCP tools and the checklist below. If you cannot access the `serverpod` and `dart` MCP servers, STOP and tell the user how to enable them.

## Serverpod App Studio

The user works on this project in `Serverpod App Studio`, a desktop app for Mac and Windows (it works the same on both) that runs the Serverpod runner and shows the Flutter app in a live preview next to its server log. Where the skills say the user runs `serverpod start`, the user has `Serverpod App Studio` instead. The user may be new to programming: explain everything in plain, non-technical language, and NEVER ask the user to run command line tools.

In `Serverpod App Studio` the user can:

- Open the project, which starts the server and the Flutter app, or connects to them if they are already running. Closing the project stops them.
- See the app in the preview, as a phone (portrait or landscape) or on a desktop.
- Read the server's log (Logs → Show Logs).
- Hot Restart (⚡ button, ⌘R on Mac, Ctrl+R on Windows), which also reloads the preview, and Full Restart (circular arrow button, ⇧⌘R or Ctrl+Shift+R).
- Create and apply database migrations (Server menu, ⌘M or Ctrl+M).
- Put the app online on Serverpod Cloud (Publish to Cloud, in the side panel).

When nothing is running, start the runner with `serverpod runner start` in `hopalong_server` as the skills describe. `Serverpod App Studio` connects to it by itself, and to a runner you restart with `serverpod runner stop` and `serverpod runner start`.

Keep the app inside `Serverpod App Studio`. Unless the user asks for it, NEVER:

- run `flutter run`, `serverpod start`, or anything else that launches the app on its own,
- launch the Flutter app on another device (Chrome, macOS, Windows, iOS, Android), open it in a web browser, or use `spawn_flutter_app`,
- leave the server stopped.

To show the user the app, tell them to look at the preview in `Serverpod App Studio`, or to open the project there if they have not. If the preview still shows the old app after a `hot_restart`, ask the user to press Hot Restart.

## Screenshots of the preview

To see the app as the user sees it in the preview, ask `Serverpod App Studio` for a screenshot:

1. Read `.appstudio/preview.json` in the project's root folder. `Serverpod App Studio` writes it while the project is open, and deletes it when the project closes: no file means the project is not open there. `screenshotUrl` is where to send the request and `token` is its password. Both change every time the project opens, so read the file again before each screenshot.
2. Send a POST with the token. On Windows, write `curl.exe`: in PowerShell, `curl` is a different command.

   ```sh
   curl -s -X POST -H "Authorization: Bearer <token>" <screenshotUrl>
   ```

3. The answer is JSON. `path` is the PNG it saved in `.appstudio/screenshots/`, with its `width` and `height` in pixels; open that file to look at it. An answer with `error` instead says why there is no screenshot, usually that the app is still starting.

The screenshot shows the app at the size the user picked (phone or desktop), without the phone frame around it. `preview.json` and the screenshots are in `.gitignore`; delete screenshots you no longer need.

## Keep Serverpod up to date

At the start of a session, compare `serverpod version` with the `serverpod` dependency in `hopalong_server/pubspec.yaml`. If the CLI is newer, upgrade the project to the CLI's version with the `serverpod-upgrading` skill, then tell the user in a sentence or two. NEVER downgrade the project without asking first.

## Putting the app online

When a version of the app works and the user is happy with it, suggest putting it online on Serverpod Cloud, so others can use it: tell them to click **Publish to Cloud** in `Serverpod App Studio`'s side panel. Suggest it once the first version is finished, and again after a larger round of changes; not after every small edit, and not again in the same session if they said no.

The first time, Publish to Cloud walks the user through creating a Serverpod Cloud project; after that it updates the one they have. When it is done it shows the app's addresses. NEVER run `serverpod cloud` or `scloud` yourself: the user publishes from `Serverpod App Studio`.

## Checklist

After doing changes, in this order:

- `dart analyze` (CLI)
- `dart format` (CLI)
- `create_migration` and `apply_migrations` (MCP - only if necessary)
- Do `serverpod` MCP `hot_restart` if required (hot reload is done automatically). Will also hot restart Flutter app
- Run tests, if applicable (`dart test` in the server package)
- Check `serverpod` MCP `tail_server_logs` and `tail_flutter_logs` for any issues.

## Testing the app

If the user asks you to test the app:

1. Use `get_flutter_app_dtd` (`serverpod` MCP) to get the Flutter app's DTD
2. Pass the DTD to `connect_dart_tooling_daemon` (`dart` MCP) to connect to the app
3. Use `flutter_driver` (`dart` MCP) to navigate through the app

The app is launched from `hopalong_flutter/lib/driver.dart`, which starts the Flutter driver extension with text entry emulation turned off so the app stays usable by hand. To let the driver type, set `enableTextEntryEmulation: true` there and `hot_restart` the app.
