# Skooldio Product Village · หมู่บ้านทีมโปรดักต์

A cozy little village where the Product team can take a short break during the workday. Walk around, chat with teammates (Skooldy-style characters), send emotes, fish for "idea fish", pin kudos, write retro notes, and use small work helpers: a standup timer, sprint countdown, focus timer and release checklists. All dialogue is in Thai.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole game: one page, no build step (the start-screen image is embedded) |
| `supabase/schema.sql` | Tables and access rules for the shared Kudos Board and Retro notes |

## Editing the team

Everything you'll want to change is at the top of the `<script>` in `index.html`:

- `TEAM`: 8 teammates. Replace each `{{NAME_x}}` with a real name. Each person also has a role, colour, size, eyes, mouth, accessory and the item they hold. The allowed values are listed in the comment above the list.
- `SPRINT`: current sprint dates (`YYYY-MM-DD`). The Sprint Garden, the balloon and the countdown use these. Retro notes are grouped by `SPRINT.start`.
- `TIPS`, `CHECKLISTS`, `LINES`, `BANTER`, `PERSONA`: tips, checklists, what each character says and which emotes they use.
- `SUPABASE`: project URL and publishable (anon) key. Leave them empty to keep kudos and notes in each person's own browser.

## Shared data (Supabase)

1. In your Supabase project, open **SQL Editor** and run `supabase/schema.sql`.
2. Copy the **Project URL** and the **publishable / anon key** from **Project Settings → API Keys** into `SUPABASE` in `index.html`.

The page can only **read and add** kudos and notes. It can't edit or delete them. To remove a note, use **Table Editor** in Supabase. The publishable key is meant to be public, but anyone who has the page link can post, so share the link inside the team only.

## Hosting

Supabase Storage serves HTML as plain text, so the page is hosted elsewhere. Both update on every push to `main`:

- **GitHub Pages**: Settings → Pages → Deploy from a branch → `main` / root.
- **Vercel**: imported from this repo, no build settings needed (static site).
