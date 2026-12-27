create table public.workout_days (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  day date not null,
  data jsonb not null check (jsonb_typeof(data) = 'object' and pg_column_size(data) < 4096),
  primary key (user_id, day)
);
alter table public.workout_days enable row level security;
revoke all on public.workout_days from anon, authenticated;
grant select, insert, update, delete on public.workout_days to authenticated;
create policy "own rows select" on public.workout_days for select to authenticated using ((select auth.uid()) = user_id);
create policy "own rows insert" on public.workout_days for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "own rows update" on public.workout_days for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "own rows delete" on public.workout_days for delete to authenticated using ((select auth.uid()) = user_id);
