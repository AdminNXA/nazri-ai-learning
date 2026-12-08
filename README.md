# NAZRIX AI LEARNING — Starter Package

This package is a working starter for the Malaysia KSSR/KSSM learning portal.

## Included
- `index.html` — responsive bilingual-ready interface
- `src/styles.css` — visual styling
- `src/app.js` — demo learning UI and Supabase email/password sign-up/login
- `supabase/schema.sql` — profile table, row-level security and new-user profile trigger

## Important current limitations
This is **not a production-ready education platform** yet.
- AI Tutor is a preview only; no AI provider is connected.
- Subject tiles are illustrative. They are not a complete DSKP-verified curriculum or question bank.
- Leaderboard and XP are sample display only. No score submission, anti-cheat or real ranking is implemented.
- Guardian email is collected for a student account and consent status is marked `pending`; guardian verification and approval are not implemented.
- Teacher/admin role management, parent-child linking, assessments, tournaments, analytics and moderation are not implemented.
- Before onboarding real minors, complete privacy/PDPA review, guardian consent, data retention/deletion, access controls and security testing.

## Supabase setup
1. Open your Supabase project.
2. Go to **SQL Editor** and run the complete contents of `supabase/schema.sql`.
3. Confirm the `profiles` table exists under **Table Editor**.
4. In **Authentication → URL Configuration**, set your production Site URL to the Vercel URL. Add the Vercel URL to Redirect URLs.
5. In **Authentication → Providers → Email**, choose whether email confirmation is required. It is recommended for real accounts.
6. The project URL and publishable key are currently configured in `src/app.js`. The publishable key is intended for browser use with correct RLS. Never put a `service_role` or secret key in frontend code.

## GitHub deployment
Upload/replace these files in the root of your existing repository:
- `index.html`
- `README.md`
- `src/app.js`
- `src/styles.css`
- `supabase/schema.sql`

Keep the folder names exactly as shown. Vercel should redeploy automatically after the GitHub commit.

## Test checklist
- Open the deployed site over HTTPS.
- Confirm status says `Supabase ready`.
- Register a test account using an email address you can access.
- If email confirmation is enabled, confirm the email before logging in.
- In Supabase Table Editor, check that one profile row exists for the test user.
- Log in, refresh, and confirm the session remains.
- Test sign out.
- Test a parent account and a student account using test data only.

## Safe next development phases
1. Secure AI Tutor backend (server-side secret storage, rate limits, moderation and logging minimisation).
2. Guardian consent and parent-child linking.
3. Teacher/admin provisioning and role-based dashboards.
4. DSKP-mapped curriculum and teacher-reviewed question bank.
5. Assessments, XP ledger, anti-cheat and ranked leaderboards.
6. Privacy, accessibility, security and load testing.
