create table public.deals (
  id text not null,
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  data jsonb not null,
  primary key (user_id, id)
);

alter table public.deals enable row level security;

create policy "own deals" on public.deals
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

grant select, insert, update, delete on public.deals to authenticated;
