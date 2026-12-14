# NAZRIX AI LEARNING — App Prototype

This is a mobile-responsive React/Vite prototype for a Malaysia-focused KSSR/KSSM gamified learning platform.

## Run locally
1. Install Node.js 20+.
2. Extract this ZIP.
3. Run `npm install`.
4. Copy `.env.example` to `.env` and add your Supabase Project URL and anon key (optional for this UI prototype).
5. Run `npm run dev`.

## Included in this prototype
- Student demo registration and sign-in (local browser demo only).
- Student overview dashboard.
- 11 learning levels (Darjah 1–6, Tingkatan 1–5).
- Subject selection.
- 20-question assessment interface, instant score and 80% pass threshold.
- Leaderboard placeholder.
- Parent Monitor, Teacher Portal and Super Admin screens.
- Mobile responsive layout.

## Important limitations
This is a front-end prototype, NOT a production-ready live learning service. Demo accounts and assessment history are stored in the browser only. The sample assessment repeats a small starter set and is not a real 20-question validated exam. No complete 500-question-per-level-per-subject bank is included. AI Tutor, AI reports, live leaderboard, parent-child identity verification, teacher class assignments, SPM mock engine, payment/subscription and production moderation are not connected.

The registration form intentionally does not collect MyKad. Do not collect or store raw MyKad in browser local storage. For production, implement a privacy-reviewed identity verification flow and store only the minimum required data.

## Production implementation order
1. Create a new Supabase project for testing.
2. Apply `supabase/schema.sql`.
3. Implement Supabase Auth and server-side role assignment. Never allow a public registration form to self-assign `admin`.
4. Keep answer keys in a private table. Use a server-side RPC/Edge Function to select questions, grade attempts and return safe results. Never expose answer keys to browser clients.
5. Complete and validate the question bank against current KSSR/KSSM DSKP and licensed/approved SPM resources.
6. Add parent-child verification, teacher class scope, moderation, audit logs and privacy/security tests.
7. Deploy to Vercel only after acceptance and security testing.

## Question-bank target
The product requirement is 500 questions per applicable subject for each of 11 levels. The target is a content requirement, not a claim that this prototype contains those records. Forecast-style SPM practice must be labelled as practice predictions, never guaranteed exam questions.
