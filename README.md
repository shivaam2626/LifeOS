# LifeOS Cloud Edition

A glassmorphism personal routine manager with Supabase email/password authentication and per-user cloud data sync.

## Included
- All LifeOS modules: dashboard, schedule, tasks, habits, gym, study/coding, meals, water, sleep, expenses, notes and analytics.
- Supabase email/password sign up, sign in and sign out.
- Per-user cloud storage in PostgreSQL (`jsonb`).
- Row Level Security (RLS) policies so each authenticated user can access only their own row.
- Browser local cache and debounced cloud saves.
- Data export/import from Analytics.

## 1. Create Supabase project
1. Create a project at https://supabase.com.
2. Open **Project Settings → API** (or API Keys).
3. Copy the Project URL and the `anon` / publishable key.
4. Open `config.js` and replace the two placeholder values.
   - Use only the public anon/publishable key in browser code.
   - NEVER use the `service_role` key in this project or expose it to the browser.

## 2. Create database table
1. Open your Supabase project → **SQL Editor**.
2. Open `database/schema.sql`, copy all SQL and run it.
3. Confirm table `lifeos_user_data` exists and RLS is enabled.

## 3. Configure authentication
1. In Supabase open **Authentication → URL Configuration**.
2. For local development, set Site URL to `http://localhost:5500` (or your Live Server port).
3. Add the same local URL to Redirect URLs.
4. Under **Authentication → Providers**, enable Email.
5. For quick local testing, you may temporarily disable email confirmation in Auth settings. For real use, keep email confirmation enabled.

## 4. Run the website
Recommended: VS Code + Live Server.
- Open this folder in VS Code.
- Install the Live Server extension.
- Right-click `index.html` → Open with Live Server.
- Create an account, then sign in.

Do not open via `file://`; use localhost so authentication redirects work.

## How cloud sync works
- One JSONB record per authenticated user is stored in `lifeos_user_data`.
- The app saves a browser cache immediately and syncs changes to Supabase shortly after.
- Signing in on another device loads the same account data from the cloud.
- The first successful sign-in migrates existing browser-cached LifeOS data if the cloud row does not exist yet.

## Important limitations of this starter
- Cloud sync is implemented as a single per-user JSON document. This is straightforward for a personal planner, but not ideal for very large datasets or collaborative use.
- Avoid editing the same account simultaneously on multiple devices; the latest save can overwrite the other device's recent changes.
- If the network is unavailable, local cache remains available in that browser, but pending changes will need a successful connection to sync.
- This project does not include password reset UI or social login yet.
