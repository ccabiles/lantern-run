-- Run once in the Supabase SQL editor.
create table public.scores (
  id bigint generated always as identity primary key,
  board smallint not null check (board in (17, 20, 22, 27, 28)),  -- 28 full run, 20 Quay, 27 Shipyard, 22 Underpier, 17 Lighthouse
  name text not null check (char_length(btrim(name)) between 1 and 16),
  time numeric(8,2) not null check (time > 5),
  falls smallint not null check (falls between 0 and 999),
  created_at timestamptz not null default now()
);
create index scores_rank on public.scores (board, time, falls);

-- Players may read and add scores. No policy lets them change or delete any.
alter table public.scores enable row level security;
revoke all on public.scores from anon, authenticated;
grant select (name, time, falls, board), insert (board, name, time, falls) on public.scores to anon;
create policy "read scores" on public.scores for select to anon using (true);
create policy "add scores" on public.scores for insert to anon with check (true);

-- Already ran an earlier copy of this file? Run only these two lines instead:
-- alter table public.scores drop constraint scores_board_check;
-- alter table public.scores add constraint scores_board_check check (board in (0, 1, 2, 3, 4, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28));
