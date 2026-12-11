-- In Supabase SQL Editor einmalig ausführen.
create table if not exists public.climbing_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  climbed_on date not null,
  place text not null,
  route text not null,
  sector text not null default '',
  grade text not null,
  stops integer check (stops >= 0),
  status text not null check (status in ('Rotpunkt','Onsight','Flash','Projektversuch','Toprope','Sturztraining','Nicht erfasst')),
  notes text not null default '',
  created_at timestamptz not null default now()
);
create index if not exists climbing_entries_user_date_idx on public.climbing_entries(user_id,climbed_on desc);
alter table public.climbing_entries enable row level security;
drop policy if exists "Read own entries" on public.climbing_entries;
drop policy if exists "Insert own entries" on public.climbing_entries;
drop policy if exists "Update own entries" on public.climbing_entries;
drop policy if exists "Delete own entries" on public.climbing_entries;
create policy "Read own entries" on public.climbing_entries for select to authenticated using ((select auth.uid()) = user_id);
create policy "Insert own entries" on public.climbing_entries for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Update own entries" on public.climbing_entries for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "Delete own entries" on public.climbing_entries for delete to authenticated using ((select auth.uid()) = user_id);
