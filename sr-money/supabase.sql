create table if not exists public.finance_data (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null default '{}'::jsonb);
alter table public.finance_data enable row level security;
create policy "own finance data" on public.finance_data for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
