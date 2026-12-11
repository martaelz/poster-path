-- Poster Path: shared directory setup for Supabase
-- Paste this whole file into Supabase > SQL Editor > New query, then click Run.
-- It is safe to run more than once.
--
-- Design: no names, no emails, no accounts. Each browser gets a random anonymous ID.
-- A public tour has a title, description and posters. A follow is just
-- (tour, anonymous ID). Everyone sees only a count of followers.

-- 0. Clean up earlier drafts of this setup (does nothing if they never existed)
drop view  if exists public.join_counts;
drop table if exists public.joins;
drop function if exists public.joins_guard();

-- 1. Tables ---------------------------------------------------------------

create table if not exists public.tours (
  id           text primary key check (char_length(id) between 3 and 64),
  owner        uuid not null default auth.uid(),
  data         jsonb not null,
  published_at timestamptz not null default now(),
  updated_at   timestamptz not null default now(),
  constraint tours_data_size check (pg_column_size(data) < 30000),
  -- no personal details: names and emails are never stored
  constraint tours_no_pii check (not (data ?| array['email','by','name','contact']))
);
create index if not exists tours_owner_idx on public.tours (owner);

create table if not exists public.follows (
  tour_id    text not null references public.tours (id) on delete cascade,
  follower   uuid not null default auth.uid(),
  created_at timestamptz not null default now(),
  primary key (tour_id, follower)
);

-- 2. Row Level Security: who can see and change what ----------------------

alter table public.tours   enable row level security;
alter table public.follows enable row level security;

drop policy if exists "anyone can read published tours" on public.tours;
create policy "anyone can read published tours"
  on public.tours for select to anon, authenticated using (true);

drop policy if exists "owners add their tours" on public.tours;
create policy "owners add their tours"
  on public.tours for insert to authenticated with check (owner = auth.uid());

drop policy if exists "owners edit their tours" on public.tours;
create policy "owners edit their tours"
  on public.tours for update to authenticated
  using (owner = auth.uid()) with check (owner = auth.uid());

drop policy if exists "owners delete their tours" on public.tours;
create policy "owners delete their tours"
  on public.tours for delete to authenticated using (owner = auth.uid());

-- A follow is private: a person can only see and remove their own.
-- Everyone else, including the tour's owner, sees only a count (view below).
drop policy if exists "people read their own follows" on public.follows;
create policy "people read their own follows"
  on public.follows for select to authenticated using (follower = auth.uid());

drop policy if exists "people follow as themselves" on public.follows;
create policy "people follow as themselves"
  on public.follows for insert to authenticated
  with check (
    follower = auth.uid()
    and exists (select 1 from public.tours t where t.id = tour_id)
  );

drop policy if exists "people can unfollow" on public.follows;
create policy "people can unfollow"
  on public.follows for delete to authenticated using (follower = auth.uid());

-- 3. Safety limits ---------------------------------------------------------

create or replace function public.tours_guard() returns trigger
language plpgsql as $$
begin
  if tg_op = 'INSERT' then
    if (select count(*) from public.tours where owner = new.owner) >= 20 then
      raise exception 'Tour limit reached (20 per person)';
    end if;
  end if;
  new.updated_at := now();
  return new;
end $$;
drop trigger if exists tours_guard_trg on public.tours;
create trigger tours_guard_trg before insert or update on public.tours
  for each row execute function public.tours_guard();

-- 4. Public follower counts (numbers only) -------------------------------

create or replace view public.follow_counts with (security_invoker = false) as
  select tour_id, count(*)::int as n from public.follows group by tour_id;

-- 5. Permissions for the web API ------------------------------------------

grant usage on schema public to anon, authenticated;
grant select on public.tours to anon, authenticated;
grant insert, update, delete on public.tours to authenticated;
grant select, insert, delete on public.follows to authenticated;
grant select on public.follow_counts to anon, authenticated;
