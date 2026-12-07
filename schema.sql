-- LifeOS Cloud Edition schema
-- Run this entire script in Supabase → SQL Editor.
create table if not exists public.lifeos_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.lifeos_user_data enable row level security;

drop policy if exists "Users can read their own LifeOS data" on public.lifeos_user_data;
create policy "Users can read their own LifeOS data"
on public.lifeos_user_data for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert their own LifeOS data" on public.lifeos_user_data;
create policy "Users can insert their own LifeOS data"
on public.lifeos_user_data for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update their own LifeOS data" on public.lifeos_user_data;
create policy "Users can update their own LifeOS data"
on public.lifeos_user_data for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Optional: keep updated_at current for direct SQL updates too.
create or replace function public.lifeos_set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists lifeos_updated_at on public.lifeos_user_data;
create trigger lifeos_updated_at
before update on public.lifeos_user_data
for each row execute function public.lifeos_set_updated_at();
