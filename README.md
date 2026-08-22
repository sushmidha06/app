# Patient app (Flutter)

Member-facing slice of the 13-stage flow: **Outreach → Patient app → Patient action**.

## Auth

Uses the same FastAPI JWT as the Vue staff app.

- Demo login: `patient@demo.com` / `password123`
- Token is stored locally and sent as `Authorization: Bearer`
- Patient tokens are **blocked** from staff APIs (`/api/members`, agents, admin)
- Portal APIs: `GET /api/patient/me`, `POST /api/patient/gaps/{id}/outcome`

The demo user is linked at backend startup to the first ingested Synthea member.

## Run

1. Start the FastAPI backend on port 8000
2. `cd patient-app && flutter pub get && flutter run`

Android emulator talks to `http://10.0.2.2:8000`. iOS simulator and Flutter web use `http://localhost:8000`. Override with `--dart-define=API_BASE=http://...`.
