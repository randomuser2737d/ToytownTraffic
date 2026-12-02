-- Toytown Traffic v63: multi-choice idea vote with hidden results. Run once in the Supabase SQL editor. Safe to run again.
-- Replaces the v62 single-choice vote (that table was empty). Results can only be read by the owner in the dashboard.
drop function if exists public.cast_poll_vote(text, int, text);
drop function if exists public.poll_results(text);
drop table if exists public.idea_votes;
create table if not exists public.idea_votes (
  poll text not null check (poll ~ '^[a-z0-9][a-z0-9-]{1,39}$'),
  choices smallint[] not null check (cardinality(choices) between 1 and 10),
  device text not null check (device ~ '^[0-9a-f]{32}$'),
  user_id uuid null,
  ip_hash text null,
  created_at timestamptz not null default now(),
  constraint idea_votes_one_per_device unique (poll, device)
);
create unique index if not exists idea_votes_one_per_user on public.idea_votes (poll, user_id) where user_id is not null;
create index if not exists idea_votes_ip on public.idea_votes (poll, ip_hash);
alter table public.idea_votes enable row level security;
revoke all on public.idea_votes from public, anon, authenticated;   -- nobody can read or change votes through the app

create or replace function public.cast_idea_vote(p_poll text, p_choices int[], p_device text) returns text
language plpgsql security definer set search_path = public, pg_temp as $$
declare uid uuid := auth.uid(); hdr json; ip text; iph text; c smallint[];
begin
  if p_poll is null or p_poll !~ '^[a-z0-9][a-z0-9-]{1,39}$' then return 'bad'; end if;
  if p_device is null or p_device !~ '^[0-9a-f]{32}$' then return 'bad'; end if;
  if p_choices is null or cardinality(p_choices) < 1 or cardinality(p_choices) > 10 then return 'bad'; end if;
  if exists (select 1 from unnest(p_choices) x where x is null or x < 0 or x > 9) then return 'bad'; end if;
  select array_agg(distinct x order by x)::smallint[] into c from unnest(p_choices) x;
  if exists (select 1 from public.idea_votes where poll = p_poll and (device = p_device or (uid is not null and user_id = uid))) then return 'already'; end if;
  -- one internet connection can vote at most 3 times per poll (a family may share wifi); stored only as a salted hash
  begin hdr := current_setting('request.headers', true)::json; exception when others then hdr := null; end;
  ip := coalesce(hdr->>'cf-connecting-ip', split_part(coalesce(hdr->>'x-forwarded-for', ''), ',', 1), '');
  iph := case when ip = '' then null else encode(extensions.digest('tt-idea-salt:' || p_poll || ':' || ip, 'sha256'), 'hex') end;
  if iph is not null and (select count(*) from public.idea_votes where poll = p_poll and ip_hash = iph) >= 3 then return 'already'; end if;
  if (select count(*) from public.idea_votes where created_at > now() - interval '1 minute') >= 120 then return 'bad'; end if;
  insert into public.idea_votes(poll, choices, device, user_id, ip_hash) values (p_poll, c, p_device, uid, iph);
  return 'ok';
exception when unique_violation then return 'already';
end $$;
revoke all on function public.cast_idea_vote(text, int[], text) from public;
grant execute on function public.cast_idea_vote(text, int[], text) to anon, authenticated;

select 'vote_ok' as marker;
