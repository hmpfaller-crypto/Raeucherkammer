create table if not exists public.recipes (id uuid primary key,owner_id uuid not null references auth.users(id),updated timestamptz not null default now(),data jsonb not null);
alter table public.recipes enable row level security;
revoke all on public.recipes from anon;
grant select,insert,update,delete on public.recipes to authenticated;
create policy "read own recipes" on public.recipes for select to authenticated using ((select auth.uid())=owner_id);
create policy "insert own recipes" on public.recipes for insert to authenticated with check ((select auth.uid())=owner_id);
create policy "update own recipes" on public.recipes for update to authenticated using ((select auth.uid())=owner_id) with check ((select auth.uid())=owner_id);
create policy "delete own recipes" on public.recipes for delete to authenticated using ((select auth.uid())=owner_id);
