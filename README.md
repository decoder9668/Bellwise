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
