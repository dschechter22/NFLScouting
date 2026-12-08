-- Restrict app_state, players and pff_rows to signed-in users.
-- Before this, the public (anon) key could read app_state and pff_rows without signing in.
-- Signed-in users keep full read and write access, as the site uses today.
-- Server-side uploads that use the secret (service role) key bypass these rules and are unaffected.
do $$
declare pol record;
begin
  for pol in select policyname, tablename from pg_policies
             where schemaname = 'public' and tablename in ('app_state', 'players', 'pff_rows') loop
    execute format('drop policy %I on public.%I', pol.policyname, pol.tablename);
  end loop;
end $$;

alter table public.app_state enable row level security;
alter table public.players   enable row level security;
alter table public.pff_rows  enable row level security;

create policy "signed in: all" on public.app_state for all to authenticated using (true) with check (true);
create policy "signed in: all" on public.players   for all to authenticated using (true) with check (true);
create policy "signed in: all" on public.pff_rows  for all to authenticated using (true) with check (true);

-- belt and braces: the anon role gets no table privileges at all
revoke all on public.app_state, public.players, public.pff_rows, public.user_data from anon;
