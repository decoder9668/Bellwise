-- Bellwise cloud schedule table
-- Run this entire script in Supabase: SQL Editor -> New query -> Run.

create table if not exists public.bellwise_schedules (
  user_id uuid primary key references auth.users (id) on delete cascade,
  events jsonb not null default '[]'::jsonb
    check (jsonb_typeof(events) = 'array'),
  updated_at timestamptz not null default now()
);

alter table public.bellwise_schedules enable row level security;

drop policy if exists "Users can read their own Bellwise schedule" on public.bellwise_schedules;
create policy "Users can read their own Bellwise schedule"
  on public.bellwise_schedules
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own Bellwise schedule" on public.bellwise_schedules;
create policy "Users can create their own Bellwise schedule"
  on public.bellwise_schedules
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Bellwise schedule" on public.bellwise_schedules;
create policy "Users can update their own Bellwise schedule"
  on public.bellwise_schedules
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
