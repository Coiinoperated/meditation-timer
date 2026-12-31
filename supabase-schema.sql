-- Meditation Timer · Private Cross-Device Sync Schema (Supabase)
-- Paste this into Supabase Dashboard → SQL Editor → Run.

create table if not exists public.meditation_vault (
  user_id uuid primary key references auth.users(id) on delete cascade,
  practices jsonb not null default '{}'::jsonb,
  sittings jsonb not null default '{}'::jsonb,
  deleted_ids jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.meditation_vault enable row level security;

create policy "Users can read their own vault"
  on public.meditation_vault
  for select
  using (auth.uid() = user_id);

create policy "Users can insert their own vault"
  on public.meditation_vault
  for insert
  with check (auth.uid() = user_id);

create policy "Users can update their own vault"
  on public.meditation_vault
  for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
