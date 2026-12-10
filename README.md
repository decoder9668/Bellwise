# Bellwise — Student Calendar

A lightweight, mobile-friendly student planner built as a single-page web app.

## Features
- Import a calendar from an **.ics** file or a timetable **.csv** file.
- Optional public ICS URL refresh when the calendar provider permits browser access (CORS).
- Live class countdown, time-left-in-class timer, and passing-period countdown.
- Automatic subject detection from common class-name keywords.
- Quick-reference formulas and concepts for Mathematics, Chemistry, Biology, Physics, English, History, Geography, Spanish, French, Computer Science, Art, Music, PE, and General study skills.
- Add classes manually, browse weekdays, and export your schedule as CSV.
- Schedule data is saved locally in the browser using localStorage.

## Accounts and multi-device sync (Supabase)

Bellwise can sync a timetable between devices using Supabase Auth and a private cloud table. GitHub Pages still hosts the app; Supabase provides sign-in and storage.

1. Create a free project at [Supabase](https://supabase.com/).
2. In the Supabase dashboard, open **SQL Editor**, create a query, paste the contents of [supabase-setup.sql](./supabase-setup.sql), and run it. This creates the schedule table and row-level security policies so each signed-in user can access only their own schedule.
3. In Supabase, open **Project Settings → API** (or **Data API / API Keys**, depending on the dashboard layout). Copy the **Project URL** and the **publishable key**. Do not use or share a secret key or service-role key.
4. In Supabase **Authentication → URL Configuration**, add `https://decoder9668.github.io/Calendar/` to the allowed redirect URLs. If email confirmation is enabled, confirm the message sent when creating an account.
5. Open Bellwise, enter the Project URL and publishable key in **Bellwise account**, and tap **Save cloud connection**.
6. Create an account or sign in. On another device, open Bellwise, enter the same Project URL and publishable key, and sign in with the same account.

The first device with a new account uploads its existing local schedule if the cloud account has no schedule yet. If a cloud schedule already exists, it is loaded onto the device. Later schedule changes are saved locally and synced to the cloud while signed in. The **Sync now** button can manually send the current device schedule.

The Project URL and publishable key are intended for browser clients. Never put a Supabase secret/service-role key in this app or commit one to GitHub. Row-level security is essential; keep the supplied policies enabled.
## CSV format
Use a header row with these columns: `title,start,end,day`

Example:
```csv
title,start,end,day
Algebra II,08:00,08:50,Monday
Chemistry,09:00,09:50,Monday
English Literature,10:00,10:50,Monday
```

Day can be a weekday name or a number (Sunday = 0 through Saturday = 6). Times may be 24-hour or AM/PM.

## Run it
Open `index.html` in a modern browser, or enable GitHub Pages:
1. Open the repository's **Settings**.
2. Select **Pages**.
3. Under Build and deployment, choose **Deploy from a branch**.
4. Select **main** and **/(root)**, then Save.
5. Open the published Pages URL shown in that section.

## Calendar notes
ICS import currently reads individual timed events and uses their weekday/time. It does not yet expand recurring-event rules (RRULE), handle all-day events as class periods, or preserve every provider-specific timezone rule. For best results, export a timetable with explicit events for each school day. Direct URL refresh depends on the calendar host allowing cross-origin browser requests; importing the downloaded .ics file is the reliable fallback.

Bellwise is a student organization aid, not an official school attendance or scheduling system.
