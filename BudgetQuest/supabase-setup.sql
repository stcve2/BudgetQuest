-- Budget Quest: run this entire script in Supabase Dashboard > SQL Editor.
create table if not exists public.budget_quest_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.budget_quest_data enable row level security;
drop policy if exists "Users can read their own Budget Quest data" on public.budget_quest_data;
create policy "Users can read their own Budget Quest data"
  on public.budget_quest_data for select to authenticated
  using (auth.uid() = user_id);
drop policy if exists "Users can insert their own Budget Quest data" on public.budget_quest_data;
create policy "Users can insert their own Budget Quest data"
  on public.budget_quest_data for insert to authenticated
  with check (auth.uid() = user_id);
drop policy if exists "Users can update their own Budget Quest data" on public.budget_quest_data;
create policy "Users can update their own Budget Quest data"
  on public.budget_quest_data for update to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Ensure the authenticated client role can use the table; RLS still limits each row.
grant select, insert, update on public.budget_quest_data to authenticated;
