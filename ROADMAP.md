# NAZRIX AI LEARNING roadmap

## Phase 1 — Platform foundation
- Responsive dashboard
- Subject catalogue
- Demo profile UI
- AI Tutor placeholder
- Leaderboard UI
- Campaign/tournament landing cards
- Supabase starter schema

## Phase 2 — Real accounts and school directory
- Supabase Auth with email verification
- Phone verification where appropriate
- Malaysia state / PPD / school directory
- Student-parent linking and guardian consent
- Role-based access for student, parent, teacher and admin
- Privacy-safe display names and profile visibility

## Phase 3 — Learning engine
- KSSR/KSSM curriculum mapping
- Question authoring/import/review tools
- BM and English content
- Practice, hints, explanations and assessments
- Progress analytics and teacher dashboard
- Target 1,000 reviewed questions per subject per school year

## Phase 4 — AI Tutor
- Secure server-side model integration
- Context by subject, school level, topic and language
- Guardrails for child-safe educational use
- Usage limits and cost controls
- Teacher-reviewed content grounding

## Phase 5 — Gamification and competitions
- XP, streaks and badges
- Monthly, quarterly and yearly leaderboards
- Campaigns and tournaments
- Qualification rounds, finals and archives
- Server-validated scoring and anti-cheating controls
- Ranking scopes: Malaysia, state, PPD, school, class and subject

## Production safeguards
- Never place service-role or AI API secrets in frontend code or GitHub.
- Add comprehensive row-level security and test it.
- Minimise personal data and implement guardian consent for minors.
- Do not expose children's full names publicly by default.
- Review applicable Malaysian privacy and child-safety requirements.
