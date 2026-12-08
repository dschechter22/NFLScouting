-- Scouting Board schema. Run once in the Supabase SQL Editor.
-- Only signed-in users can read or write. Turn off public sign-ups so the only accounts are ones you create.

-- One row per player: the full player object the site uses (bio, seasons with stats and sources, film scores, notes).
create table if not exists public.players (
  id          text primary key,
  pos         text not null,
  pff_id      text unique,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

-- Settings: grading config, weights, tiers, glossary edits. One row with id 'main'.
create table if not exists public.app_state (
  id          text primary key default 'main',
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);

-- Raw PFF export rows, kept so stats can be re-mapped later without re-uploading files.
create table if not exists public.pff_rows (
  table_key   text not null,          -- e.g. 'passing_summary'
  season      int  not null,
  pff_id      text not null,
  row         jsonb not null,
  imported_at timestamptz not null default now(),
  primary key (table_key, season, pff_id)
);

alter table public.players   enable row level security;
alter table public.app_state enable row level security;
alter table public.pff_rows  enable row level security;

drop policy if exists "signed in full access" on public.players;
drop policy if exists "signed in full access" on public.app_state;
drop policy if exists "signed in full access" on public.pff_rows;
create policy "signed in full access" on public.players   for all to authenticated using (true) with check (true);
create policy "signed in full access" on public.app_state for all to authenticated using (true) with check (true);
create policy "signed in full access" on public.pff_rows  for all to authenticated using (true) with check (true);
