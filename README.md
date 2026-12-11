# NAZRIX AI LEARNING — MVP Starter

Premium dark UI starter for a Malaysia-first KSSR/KSSM learning platform (Darjah 1–6, Tingkatan 1–5), BM/English, web app + Android PWA.

## Included
- `index.html`: responsive student dashboard, AI Tutor UI, starter practice, profile form
- `config.js`: public Supabase URL + anon/publishable key placeholders
- `supabase/schema.sql`: starter database, RLS policies, profile trigger, attempts and AI usage
- `supabase/functions/ai-tutor/index.ts`: authenticated AI Tutor Edge Function; AI key stays server-side
- `manifest.webmanifest`, `sw.js`, `assets/icon.svg`: PWA basics

## Important product status
This is a runnable MVP foundation, not a complete production education platform. It does not yet include a complete official KPM content bank, verified curriculum mapping, parent-child consent workflow, teacher/school multi-tenancy, subscription billing, moderation console, robust abuse/rate-limit controls, formal security testing, or production-grade accessibility testing. The sample questions are demonstrations only. Do not market the sample questions as official KPM content.

## 1. Create Supabase project
1. Create a project at https://supabase.com.
2. Open SQL Editor and run `supabase/schema.sql`.
3. In Project Settings / API, copy Project URL and anon/publishable key.
4. Put those two public values in `config.js`.
5. Never put the `service_role` key or AI provider key in browser files or GitHub.

## 2. Configure AI Tutor
Deploy the Edge Function folder `supabase/functions/ai-tutor`.
Set server-side function secrets:
- `OPENAI_API_KEY` = your provider API key
- `OPENAI_MODEL` = model available to your API account (default in code: `gpt-4o-mini`)
- `ALLOWED_ORIGIN` = your deployed app origin, e.g. `https://YOUR_USERNAME.github.io`

The Edge Function uses the authenticated user's session and Supabase profile. The API key is never sent to the browser.

For a CLI deployment, use a computer with Supabase CLI:
```bash
supabase login
supabase link --project-ref YOUR_PROJECT_REF
supabase secrets set OPENAI_API_KEY=YOUR_KEY OPENAI_MODEL=gpt-4o-mini ALLOWED_ORIGIN=https://YOUR_USERNAME.github.io
supabase functions deploy ai-tutor
```
If using only Android Chrome, use Supabase Dashboard's Edge Functions editor/deployment interface if available for your project, or GitHub Codespaces / another supported browser-based terminal. Do not paste secrets into GitHub source files.

## 3. Publish frontend with GitHub Pages
1. Create a GitHub repository, e.g. `nazrix-ai-learning`.
2. Upload `index.html`, `config.js`, `manifest.webmanifest`, `sw.js`, and `assets/`.
3. GitHub repository → Settings → Pages.
4. Choose deploy from branch, select `main` and `/root`, then Save.
5. Open the Pages URL on Android Chrome.
6. In Chrome menu, choose **Install app** or **Add to Home screen**.

If hosting under a repository subpath, the relative URLs in this starter should work. Set `ALLOWED_ORIGIN` to the exact Pages origin (not a wildcard) before production.

## 4. First test
- Sign up with a test email.
- Confirm email if confirmation is enabled.
- Log in.
- Open Profile and save a demo profile.
- Open AI Tutor and ask a simple maths question.
- Open Practice and try the demonstration questions.

## 5. Security and child protection — required before real launch
- Implement verified parent/guardian account linking and consent; do not rely on the profile dropdown alone.
- Ensure only guardian-approved minor accounts can use AI or be enrolled.
- Build admin-only consent review using server-side authorization; never let users self-assign admin.
- Add atomic per-user and per-IP rate limits, abuse monitoring, and provider spend limits.
- Add retention/deletion workflows and privacy notice consistent with Malaysia PDPA and applicable child-data requirements.
- Add teacher/school tenancy, roster permissions, and data isolation before onboarding institutions.
- Review content licensing and verify curriculum mapping against current official KPM documents.
- Run security review, penetration testing, accessibility testing and load testing.
- Add payment gateway only after legal, tax, refund and subscription terms are ready.

## 6. Known MVP limitations
- Signup currently creates a default student profile with guardian consent `pending`.
- The UI does not yet provide a secure guardian consent flow.
- Profile role editing is a demo convenience; production must restrict role changes to trusted server-side workflows. The SQL policy prevents self-assigning `admin`, but role elevation to parent/teacher still needs to be restricted before production.
- The starter practice bank contains only three demo questions.
- AI usage quota in the Edge Function is a basic starter check; it is not an atomic rate limiter and must be replaced before public launch.
- The current practice counter is a prototype and should be scoped to the authenticated user in production.

## Commercial target
RM100,000 MRR is a business target, not a forecast. Validate willingness to pay with parents, tuition centres and schools before scaling. Track paid active subscribers, churn, acquisition cost, AI cost per learner and gross margin.
