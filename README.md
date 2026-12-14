# TRANTE AI

TRANTE AI — IMAGINE · DESIGN · CREATE

Flutter Android app + Node.js backend. OpenAI API keys stay on the server.

## Included
- Flutter Arabic-first creative studio home screen
- Prompt Engineer screen powered by the backend
- Node.js/Express backend using the OpenAI Responses API
- Environment-based API key configuration
- Basic GitHub Actions Android build workflow

## Requirements
- Flutter stable SDK
- Node.js 20+
- OpenAI API key with API billing enabled

## Run backend
```bash
cd backend
cp .env.example .env
# Add OPENAI_API_KEY to backend/.env
npm install
npm run dev
```

## Run Flutter app
```bash
cd app
flutter pub get
flutter run
```

For Android emulator, the app uses `http://10.0.2.2:8080`.
For a physical phone, change `apiBaseUrl` in `app/lib/config.dart` to your server's HTTPS URL.

## Security
Never put OPENAI_API_KEY in Flutter, GitHub source, screenshots, or chat.
Deploy the backend with HTTPS and configure the key as a server environment variable.
This starter is not production-ready: add authentication, rate limits, quotas, logging controls,
and abuse prevention before public release.
