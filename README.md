# BlenderSchool

A W3Schools-style website for learning Blender as a complete beginner, with progress tracking in an SQL database.

**Author:** Sara Šmon · school project 2026

## Two versions

| Version | Where | Database |
|---|---|---|
| **Web (GitHub Pages)** | repository root (`index.html`) | SQLite running in the browser (sql.js), saved in IndexedDB |
| **Server (PHP)** | `php/` folder | MySQL, runs in XAMPP (see `php/README.md`) |

Both use the same tables and the same SQL queries.

### Online database (Supabase, PostgreSQL)

GitHub Pages cannot run PHP or MySQL, so the web version uses **Supabase**, a hosted PostgreSQL database with user accounts:

- Sign up / log in with **Supabase Auth** (passwords are stored as bcrypt hashes by Supabase, never in the website code)
- Tables `uporabnik`, `napredek`, `rezultat_kviza`, `objava`, `komentar` live online (`db/supabase.sql`), so progress is the same on every device and everyone sees the same gallery
- Gallery images go to Supabase Storage (bucket `galerija`)
- **Row Level Security**: each user can only change their own rows, emails are not public
- Lesson content, modules, shortcuts and quiz questions are the same for everyone, so they stay in `db/database.sql` and `db/kvizi.sql`
- The browser keeps a copy in SQLite (sql.js), so the **SQL database** page can still run SELECT queries

Setup: run `db/supabase.sql` in the Supabase SQL Editor and paste the project URL and publishable key into `js/nastavitve.js`. If `js/nastavitve.js` is empty, the site falls back to a database that only lives in the browser.

Test account (only in the browser-only mode): **luka17** / **demo123**

## Features

- Sign up and log in (passwords are hashed: PBKDF2 in the web version, bcrypt in PHP)
- 8 modules and 26 lessons (including Animation & Rigging: keyframes, bones, posing); every basic lesson is a step-by-step mini project (what to click, which menu, which key, a "Check" after each step) with a rendered picture for every step, sidebar, Previous/Next
- 3 guided projects (coffee mug, cute cottage, snowman) with a rendered picture for every step and a finished `.blend` file to compare
- 1 long course: Low-Poly Character (6 chapters, 22 steps, about 6 hours) with a render for every step and a finished `.blend` file
- "Mark as complete" button and progress percentage
- Profile with progress per module
- Cheat sheet with 54 shortcuts, search and category filters
- Quizzes: one W3Schools-style quiz at the end of every module (49 questions), score with explanations, best score saved on the profile
- Gallery: uploading unlocks at 100% of a module (JPG/PNG only, max 5 MB), comments
- **SQL database** page: see all tables and run SELECT queries live
- Animations: page transitions, reveal on scroll, counters, confetti, toasts

All 3D images, GIFs and project step images were rendered in Blender 5.0 (Cycles) for this project.

## Structure

```
index.html          main page
css/style.css       styles
js/nastavitve.js    Supabase project URL and publishable key
js/oblak.js         online database (Supabase): accounts, saving, sync
js/db.js            SQLite database in the browser, saving, passwords
js/app.js           pages and app logic
js/animacije.js     animations
js/vendor/          sql.js (SQLite for the browser, MIT license)
db/database.sql     tables and lesson content
db/kvizi.sql        quiz tables and questions (loaded automatically)
db/supabase.sql     online PostgreSQL tables + security rules (run in Supabase)
img/lekcije/        lesson images (koraki/ = one picture per step)
img/projekti/       step-by-step project images
files/              finished .blend files for the projects
php/                PHP + MySQL version
```

## Data model

- `uporabnik` (user) 1:N `napredek` (progress) N:1 `lekcija` (lesson) N:1 `modul` (module)
- `uporabnik` 1:N `objava` (post) 1:N `komentar` (comment)
- `bliznjica` (shortcut, standalone table)
- `modul` 1:N `kviz_vprasanje` (quiz question)
- `uporabnik` 1:N `rezultat_kviza` (quiz result) N:1 `modul`

Progress is calculated live: completed lessons / all lessons × 100.
