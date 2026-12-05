# Aima Ormoc Donor App

The donor app for **Aima Ormoc**, a system for coordinating blood inventory, donors, blood requests and blood drives. It is a Flutter app for **donors only**. The backend, the staff and administrator panels and the donor web panel are in the main repository, [aima-ormoc](https://github.com/Coder-Lazuli/aima-ormoc); this app is a client of that project's API and holds no business rules or data of its own.

> **Status:** a pilot-stage research project. It has been run with real users for testing, not as a certified clinical system. Read [Data protection](#data-protection) before putting real people's information in it.

---

## What a donor can do

- Sign in with an email address and password, and confirm a new device with a code sent to one of their contacts.
- See when they can next donate, their blood type and their donor QR code (shown for staff to scan; the app has no scanner).
- Read their donation history and follow a donation visit that is under way.
- Browse upcoming and ongoing blood drives, with the host's logo and cover photo, and say they are willing to attend.
- See the open blood requests for their blood type, with how many donations are still needed and where to give, and share a request.
- See the facilities, their opening hours, contacts and which blood types and components are low.
- Receive notifications and push alerts, with breaks and per-group choices.
- Manage their contacts (add and verify an email address or a mobile number), their password and their trusted devices.
- Turn approximate location sharing on or off, deactivate the account, and use "Stop using my data".

Staff create donor accounts in person. There is no self-registration, and the app has no staff or administrator screens.

## Built with

- Flutter and Dart, with `material_3_expressive` and `material_ui` for the screens.
- Riverpod and `ChangeNotifier` view models, with repositories and services between the views and the API.
- A Dio client **generated** from the main repository's OpenAPI spec (`lib/api_client/`).
- Secure storage for the session, Firebase Cloud Messaging for push, `geolocator` and `workmanager` for the optional approximate location.

## What you need

- Flutter 3.47.2 (Dart `^3.13.2`). Later versions are untested.
- Android Studio for Android, Xcode for iOS.
- A running copy of the [main repository](https://github.com/Coder-Lazuli/aima-ormoc) for the app to talk to, with working email delivery for sign-in codes.

## Setup

```bash
git clone https://github.com/cemlapiz/aima_ormoc_mobile.git aima-ormoc-mobile   # set this to this repository's address
cd aima-ormoc-mobile
flutter pub get
flutter gen-l10n
```

`flutter pub get` removes the generated localisation files, which are committed, so run `flutter gen-l10n` after it.

## Configuration

Two build-time settings, passed with `--dart-define`:

| Setting | Default | What it does |
|---|---|---|
| `AIMA_API_URL` | `http://localhost:8000/api/v1` | The server the app talks to. The address may or may not end in `/api/v1`. An Android emulator reaches the computer at `http://10.0.2.2:8000/api/v1`; a phone needs the computer's address on your network. |
| `AIMA_ENABLE_DEMO_AUTH` | `true` in debug builds | Turns on the offline demo account. A release build always turns it off. |

```bash
flutter run --dart-define=AIMA_API_URL=http://10.0.2.2:8000/api/v1 --dart-define=AIMA_ENABLE_DEMO_AUTH=false
```

### The offline demo

A debug build can run without a server, on made-up data, for looking at the screens:

```bash
flutter run -d chrome --dart-define=AIMA_ENABLE_DEMO_AUTH=true
```

Choose **Use demo account**. The sample credentials are `donor.demo@aima.test` and `AimaDemo!2026`. Nothing leaves the device and no real person's data is involved.

### Push notifications

Push uses Firebase Cloud Messaging and needs your own Firebase project, which is not in this repository:

1. Create a Firebase project and add an Android app with this app's application ID.
2. Download its `google-services.json` into `android/app/`. The file is git-ignored; never commit it.
3. Give the server a Firebase service account so it can send (see the main repository's README).

Without the file the app still runs, and simply has no push.

## Building

```bash
flutter build apk --release \
  --dart-define=AIMA_ENABLE_DEMO_AUTH=false \
  --dart-define=AIMA_API_URL=https://your-server.example/api/v1
```

Before you distribute a build:

- The application ID is the placeholder `com.example.aima_ormoc_mobile`. Change it for your own (in `android/app/build.gradle.kts`, and the bundle identifier for iOS).
- The release build is signed with the debug key. Set up your own signing.

For an iPhone build without code signing, `codemagic.yaml` builds an unsigned `.ipa` on a Codemagic Mac. Set `AIMA_API_URL` in it to your server first.

## The API client

The client in `lib/api_client/` is generated from the main repository's OpenAPI spec and is committed. Never edit it by hand. To regenerate it after the API changes:

```bash
# copy api.json from the main repository to openapi.json here (openapi.json is git-ignored)
npx @openapitools/openapi-generator-cli generate -i openapi.json -g dart-dio -o lib/api_client \
  --ignore-file-override lib/api_client/.openapi-generator-ignore \
  --additional-properties=pubName=aima_api_client
cd lib/api_client && dart pub get && dart run build_runner build --delete-conflicting-outputs
```

The generator needs Java. Delete the `.openapi-generator/` folder it writes, and any model file the spec no longer lists.

## How the code is laid out

- `lib/ui/features/` — one folder per area (sign-in, home, drives, requests, profile, notifications), with views that draw state and view models that hold it.
- `lib/data/` — repositories and services; the only code that talks to the API.
- `lib/domain/models/` — the app's own presentation models.
- `lib/core/` — the shared HTTP client, secure storage, push and platform helpers.
- `lib/l10n/` — the strings (`app_en.arb`) and their generated Dart.

A read is retried with backoff; a write is never retried, since a repeated write can double-apply. Tokens, codes and donor details are never logged.

## Tests

```bash
flutter analyze
flutter test
```

## Data protection

The app shows a donor's own health-related record. Treat any deployment as handling personal data: use HTTPS, keep the server's settings private, and follow the data protection rules that apply where you run it. The app stores its session in the platform's secure storage. Location sharing is optional and approximate: while a donor has it on, the app reports one approximate position when they turn it on and then at most hourly in the background, and never shows or stores where the donor is. The terms a donor accepts come from the server.

## License

[MIT](LICENSE).
