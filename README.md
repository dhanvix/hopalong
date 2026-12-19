# HopAlong

A calm, minimal, daily car and bike pooling app for campus and office commuters (built on the Hyderabad / MRCET corridor).

HopAlong focuses on **repeat daily trust**, **relay seat handoffs**, **privacy auto-close after drop-off**, and **transparent cost-splitting** — without clutter, paid map SDKs, or hidden phone numbers.

> **Repository layout:** The app lives inside [`hopalong/`](hopalong/) as a Flutter + Serverpod Dart workspace (`hopalong_flutter`, `hopalong_server`, `hopalong_client`).

---

## Key Features

- **Two-Way Verification & Document Badges:** Phone OTP & campus/org email verification, clearly labeled DigiLocker (Demo) consent, and manual masked verification (Offline e-KYC / masked photo). Displays the **exact names and statuses** of verified or submitted documents — zero opaque scores and zero raw Aadhaar numbers or ID images stored.
- **Smart Matching & 3-Tier Rare-Route Rescue:**
  - **Tier 1 — Direct Overlap & Relay Seats (`A→B→C→D`):** Matches open segment slices even when earlier segments are occupied (e.g., Neha occupies `Secunderabad → Bowenpally` so `Bowenpally → MRCET` stays open for handoff).
  - **Tier 2 — Smart Meet-Point:** Suggests a nearby boarding stop when no doorstep ride exists (e.g., `Alwal → MRCET` suggests meeting at `Suchitra Junction`).
  - **Tier 3 — Corridor Waitlist:** Pools demand on rare routes (e.g., `Sainikpuri → Financial District`).
- **Morning Autopilot:** One-tap `I'm In` / `Skip Today` daily commute card backed by recurring Mon–Fri plans.
- **Acceptance Probability & Live Request Funnel:** Honest rule-based estimate (`High` / `Good` / `Low`) before requesting, real-time Serverpod streams (`Sent → Seen → Accepted`), side-by-side **Compare & Confirm** sheet, atomic seat booking (`LockMode.forUpdate`), and automatic release of competing requests.
- **Active Trip Safety & "Strangers Again" Privacy:**
  - Pure-Dart **30-second rotating pickup QR** (`SHA-256`) + pure-meter **GPS proximity check (`≤ 150 m`)**.
  - **Mutual Digital ID Card** showing counterpart's verified/submitted documents and masked plate.
  - Custom-painted **Live Corridor Tracker & ETA** (no paid map APIs).
  - Temporary live **Trip Chat**, simulated **Masked Proxy Calling**, and **SOS Alert** logging (`112` / `181` + Trusted Contact).
  - Completing drop-off permanently revokes the QR, expires the masked line, and **deletes temporary chat messages**.
- **Transparent Cost Split & UPI:** Fixed vehicle baseline (`₹14/km` car, `₹4.71/km` default bike average with `commuter`/`scooter`/`cruiser` categories) divided by `1 driver + N passengers`, plus a **10% platform fee** on each passenger's base share. The driver never pays on the platform. Renders a scannable pure-Dart `upi://pay` QR with copyable UPI ID/link, dynamic `+1 Passenger` preview (cars), GPS fare disputes, and late-cancel backup swap (`-5` reliability).
- **Verified Circles, Referrals & Weekday Streaks:** `MRCET Campus` and `HITEC Tech Park` circles, privacy-safe leaderboard (zero emails/phones), `+50 pts` peer referrals (e.g. `MRCET-RIDE`), weekday ride streaks, badges, and tomorrow's repeat reminder.

---

## Tech Stack

- **Frontend:** Flutter (Web/Chrome & mobile), Material 3 calm light theme, `google_fonts` (`Plus Jakarta Sans`), pure-Dart `qr` (`^4.0.1`)
- **Backend:** Serverpod 4.2.0 (Dart), PostgreSQL with migrations, `session.messages` real-time streams, `crypto` (`SHA-256` rotating QR tokens)
- **Design Rules:** Soft off-white `#F7F8FA`, white rounded cards `#FFFFFF` with `#E8ECF1` borders, dark slate `#16202A`, muted gray `#667085`, calm teal `#0F766E`, soft mint `#E6F4F1`, amber `#D97706` warnings, and coral-red `#DC2626` reserved strictly for SOS.

---

## Demo Roles

Use the top-right **Demo Role** switcher chip to preview both rider and driver workflows:

| Role | Details | Corridor | Verification State |
| :--- | :--- | :--- | :--- |
| **Arjun** | Rider | Secunderabad / Kompally → MRCET | Phone OTP, MRCET Email, Live Selfie, Aadhaar (Offline e-KYC) |
| **Riya** | Driver (Car) · Circle Ambassador (`MRCET-RIDE`) | Secunderabad → Bowenpally → Suchitra → Kompally → MRCET | DigiLocker (Demo): Aadhaar, Driving License, RC + Phone, Email, Selfie |
| **Kabir** | Driver (Bike) | Suchitra Junction → Kompally → MRCET | Submitted / Pending Review: Aadhaar, Driving License, RC + Phone, Email, Selfie |
| **Meera** | Driver (Car, **Women-Only**) | Kompally → Gundlapochampally → MRCET | DigiLocker (Demo): Aadhaar, Driving License, RC + Phone, Email, Selfie |

> Two quiet background demo riders (**Neha** and **Rohan**) are also seeded automatically to populate Neha's relay seat hold (`Secunderabad → Bowenpally`) and the rare-corridor waitlist (`Sainikpuri → Financial District`).

Demo users, routes, relay holds, autopilot schedules, waitlist entries, circles, memberships, and starter habit profiles are seeded **idempotently on first load** against a brand-new empty PostgreSQL database.

---

## Local Development

```powershell
# 1. Start the Serverpod backend & embedded PostgreSQL database
cd hopalong/hopalong_server
serverpod runner start

# 2. Run the Flutter app in Chrome
cd ../hopalong_flutter
flutter run -d chrome --dart-define=SERVER_URL=http://localhost:8080/
```

Run analyzer checks and tests:

```powershell
cd hopalong/hopalong_server
dart analyze
dart test
```
