create table if not exists public.student_data (user_id uuid primary key references auth.users(id) on delete cascade, profile jsonb not null, updated_at timestamptz not null default now());
alter table public.student_data enable row level security;
revoke all on public.student_data from anon;
grant select, insert, update, delete on public.student_data to authenticated;
drop policy if exists student_own on public.student_data;
create policy student_own on public.student_data for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
