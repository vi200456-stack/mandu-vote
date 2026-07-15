-- ============================================
-- 네이밍 공모전 투표 DB 스키마 (Supabase)
-- Supabase 대시보드 > SQL Editor 에 붙여넣고 RUN
-- ============================================

create table if not exists public.votes (
  id           uuid primary key default gen_random_uuid(),
  voter_name   text not null,
  category     text not null,      -- shrimp / chicken / kimchi
  product_name text not null,
  created_at   timestamptz default now(),
  -- 한 이름은 카테고리별 1표만 (중복 투표 방지)
  unique (voter_name, category)
);

-- Row Level Security 켜기
alter table public.votes enable row level security;

-- 누구나 투표(INSERT) 가능
create policy "anyone can vote"
  on public.votes for insert
  to anon
  with check (true);

-- 누구나 집계(SELECT) 가능
create policy "anyone can read tally"
  on public.votes for select
  to anon
  using (true);

-- 실시간(Realtime) 브로드캐스트 활성화
alter publication supabase_realtime add table public.votes;
