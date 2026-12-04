-- Toytown Traffic v65: show the results of finished polls to everyone. Run once in the Supabase SQL editor. Safe to run again.
-- Only polls listed in public.closed_polls show results, and only the totals (how many picked each option), never who voted.
-- Closing a poll also stops new votes for it. To close a future poll: insert into public.closed_polls(poll) values ('<poll id>');
create table if not exists public.closed_polls (
  poll text primary key check (poll ~ '^[a-z0-9][a-z0-9-]{1,39}$'),
  closed_at timestamptz not null default now()
);
alter table public.closed_polls enable row level security;
revoke all on public.closed_polls from public, anon, authenticated;
insert into public.closed_polls(poll) values ('next-2026-12') on conflict do nothing;

create or replace function public.idea_poll_results(p_poll text) returns jsonb
language sql stable security definer set search_path = public, pg_temp as $$
  select case when not exists (select 1 from public.closed_polls c where c.poll = p_poll) then null else
    jsonb_build_object('poll', p_poll,
      'voters', (select count(*) from public.idea_votes v where v.poll = p_poll),
      'counts', (select coalesce(jsonb_agg(coalesce(n, 0) order by i), '[]') from generate_series(0, 9) i
                 left join (select x::int k, count(*) n from public.idea_votes v, unnest(v.choices) x where v.poll = p_poll group by 1) q on q.k = i))
  end
$$;
revoke all on function public.idea_poll_results(text) from public;
grant execute on function public.idea_poll_results(text) to anon, authenticated;

-- a closed poll takes no more votes
create or replace function public.idea_votes_closed_guard() returns trigger language plpgsql security definer set search_path = public, pg_temp as $$
begin
  if exists (select 1 from public.closed_polls where poll = new.poll) then raise exception 'poll closed'; end if;
  return new;
end $$;
revoke all on function public.idea_votes_closed_guard() from public, anon, authenticated;
drop trigger if exists aa_closed_guard on public.idea_votes;
create trigger aa_closed_guard before insert on public.idea_votes for each row execute function public.idea_votes_closed_guard();

notify pgrst, 'reload schema';
select 'poll_results_ok' as marker;
