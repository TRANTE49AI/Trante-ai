# TRANTE AI
TRANTE AI — IMAGINE · DESIGN · CREATE

Starter project: Flutter Android app + Node.js backend. The OpenAI API key stays on the server.

## Project structure
- `app/`: Flutter Android client (Arabic RTL starter UI)
- `backend/`: Node.js/Express API using the OpenAI Responses API
- `.github/workflows/android.yml`: GitHub Actions APK build workflow

## Backend setup
1. Use Node.js 20 or newer.
2. Copy `backend/.env.example` to `backend/.env`.
3. Set `OPENAI_API_KEY` in the server environment. Never commit `.env`.
4. Run `npm install` then `npm run dev`.

## Flutter setup
Run `flutter pub get` and `flutter run` inside `app/`.
For a physical Android phone, set `apiBaseUrl` in `app/lib/config.dart` to your deployed HTTPS backend URL.
The default `10.0.2.2` address is for the Android emulator only.

## Security and release
This is a starter, not a production-ready public service. Before public launch add authentication, rate limits, quotas, monitoring, privacy controls, and secure HTTPS hosting. Do not place API keys in Flutter code, APK assets, GitHub, screenshots, or chat.
