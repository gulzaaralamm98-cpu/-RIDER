# RIDER — Starter Project

Bihar-first ride booking platform starter. Brand: premium black + golden yellow.
This starter contains:
- `mobile/`: Flutter single-APK starter with Customer and Captain modes.
- `backend/`: Express + PostgreSQL + Socket.IO starter API.
- `website/`: Next.js public website starter.
- `database/schema.sql`: initial database schema.

## Important status
This is a development starter, not a production-ready ride-hailing service. The mobile UI currently uses local demo state; real booking requires the backend, authenticated user accounts, maps/GPS, captain matching, notifications, payment gateway, operational support, and applicable transport approvals.

## 1. Mobile app
Install Flutter and Android Studio, then:

```bash
cd mobile
flutter pub get
flutter run
```

To build a debug APK:

```bash
flutter build apk --debug
```

The app has a role selector and a demo Customer/Captain flow. The backend URL is not wired into the UI yet.

## 2. Backend
Requirements: Node.js 20+ and PostgreSQL.

```bash
cd backend
cp .env.example .env
npm install
```

Create a PostgreSQL database, apply `database/schema.sql`, then set `DATABASE_URL` in `.env`.

```bash
npm run dev
```

Health check: `GET http://localhost:4000/api/health`

Create a ride:
```bash
curl -X POST http://localhost:4000/api/rides \
  -H "Content-Type: application/json" \
  -d '{"customerName":"Demo Customer","pickupText":"Patna Junction","dropText":"Gandhi Maidan","vehicleType":"BIKE"}'
```

List rides: `GET http://localhost:4000/api/rides`

## 3. Website
Requirements: Node.js 20+.

```bash
cd website
npm install
npm run dev
```

Open http://localhost:3000

## 4. Next implementation milestones
1. OTP authentication and role-based authorization.
2. Captain KYC workflow and admin approval.
3. Google Maps Places, Routes and device location permissions.
4. PostGIS nearby-captain search and atomic ride assignment.
5. Socket.IO authenticated ride events and location updates.
6. Payment gateway order creation + verified webhooks.
7. Push notifications, cancellation/refund rules, audit logs.
8. Bihar-specific legal, permit, insurance, tax and aggregator compliance review before public launch.

Never put secret API keys in Flutter or browser code. Keep secrets in backend environment variables.
