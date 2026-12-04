-- =============================================================================
-- 생활 백과(care_guides): 수유 · 수면 · 건강 · 돌봄
--
-- "아기 정보를 입력하면 그 월령에 필요한 정보를 모두 보여준다"는 목표에서
-- 발달/이유식/놀이/접종/안전 외에 비어 있던 일상 영역을 채운다.
-- 다른 공용 콘텐츠와 같은 규칙: 누구나 게시된 항목 읽기, 관리자만 쓰기.
-- =============================================================================

create table public.care_guides (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique check (slug ~ '^[a-z0-9-]+$'),
  category text not null check (category in ('feeding', 'sleep', 'health', 'care')),
  title text not null,
  emoji text not null default '📌',
  min_month smallint not null check (min_month between 0 and 36),
  max_month smallint not null check (max_month between 0 and 36),
  summary text not null default '',
  tips text[] not null default '{}',
  -- "이럴 땐 진료 상담" 목록. 진단이 아니라 병원에 연락할 신호만 적는다.
  see_doctor text[] not null default '{}',
  sort_order integer not null default 0,
  is_published boolean not null default true,
  is_sample boolean not null default false,
  reviewed_at date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (min_month <= max_month)
);

comment on table public.care_guides is '생활 백과: 수유(feeding)·수면(sleep)·건강(health)·돌봄(care). 월령 범위로 선택한다.';

create index care_guides_month_idx on public.care_guides (min_month, max_month);

create trigger set_updated_at before update on public.care_guides
  for each row execute function public.set_updated_at();

-- 출처 연결 대상에 care_guide 추가
alter table public.content_source_relations
  drop constraint if exists content_source_relations_content_type_check;
alter table public.content_source_relations
  add constraint content_source_relations_content_type_check check (content_type in (
    'development_item', 'journey_stop', 'weekly_guide', 'feeding_stage', 'food',
    'recipe', 'activity', 'vaccine', 'safety_guide', 'care_guide'
  ));

-- RLS
alter table public.care_guides enable row level security;

create policy "care_guides: public read" on public.care_guides
  for select to anon, authenticated using (is_published or public.is_admin());
create policy "care_guides: admin insert" on public.care_guides
  for insert to authenticated with check (public.is_admin());
create policy "care_guides: admin update" on public.care_guides
  for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "care_guides: admin delete" on public.care_guides
  for delete to authenticated using (public.is_admin());
