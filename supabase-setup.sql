create table if not exists public.wj_user_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  state jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.wj_user_state enable row level security;

revoke all on public.wj_user_state from anon, authenticated;
grant select, insert, update, delete on public.wj_user_state to authenticated;

drop policy if exists "Users can manage their own WJ Craft3D state" on public.wj_user_state;
create policy "Users can manage their own WJ Craft3D state"
  on public.wj_user_state
  for all
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
