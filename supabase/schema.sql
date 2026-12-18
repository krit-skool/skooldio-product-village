-- Skooldio Product Village: shared Kudos Board + Retro notes
-- Run once in Supabase → SQL Editor.

create table if not exists public.kudos (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  to_idx smallint not null check (to_idx between 0 and 19),
  from_idx smallint not null check (from_idx between 0 and 19),
  text text not null check (char_length(text) between 1 and 140)
);

create table if not exists public.retro_notes (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  sprint text not null check (char_length(sprint) between 1 and 40),
  kind text not null check (kind in ('like', 'wish', 'next')),
  text text not null check (char_length(text) between 1 and 120),
  by_idx smallint check (by_idx between 0 and 19)
);

alter table public.kudos enable row level security;
alter table public.retro_notes enable row level security;

-- The page uses the public (anon / publishable) key: it may read and add, never edit or delete.
drop policy if exists "village read kudos" on public.kudos;
drop policy if exists "village add kudos" on public.kudos;
drop policy if exists "village read retro" on public.retro_notes;
drop policy if exists "village add retro" on public.retro_notes;
create policy "village read kudos" on public.kudos for select to anon using (true);
create policy "village add kudos" on public.kudos for insert to anon with check (true);
create policy "village read retro" on public.retro_notes for select to anon using (true);
create policy "village add retro" on public.retro_notes for insert to anon with check (true);

grant select, insert on public.kudos, public.retro_notes to anon;
