# NAZRIX AI LEARNING

A mobile-friendly prototype for a Malaysia-focused KSSR/KSSM learning platform.

## Current prototype
- Dashboard and subject catalogue starter
- BM / English interface choices
- AI Tutor placeholder (not connected to a live AI model)
- Leaderboard interface with monthly, quarterly and yearly tabs (demo data only)
- Campaign and tournament cards
- Demo learner profile form
- Supabase starter schema for profiles, subjects, questions, learning activity, competitions and badges

## Run locally
Open `index.html` in a browser, or deploy the repository to Vercel.

## Deploy with Vercel
1. Push the project files to GitHub.
2. Sign in to Vercel using GitHub.
3. Import `nazrix-ai-learning`.
4. Keep the framework preset as Other.
5. Deploy.

## Supabase
Create a Supabase project, then run `supabase/schema.sql` in SQL Editor. The current frontend is not yet connected to Supabase Auth or database.

## Important
This is a foundation prototype, not a production-ready education service. Do not enter real student information. Add secure authentication, parent/guardian consent, role-based access, data retention controls and security testing before public use. The AI Tutor is a placeholder until a secure server-side AI integration is implemented. The demo leaderboard uses sample names and points.

The 1,000-question-per-subject-per-grade target is a content goal. Questions must be authored/reviewed against the applicable KPM DSKP before being represented as curriculum-aligned.
