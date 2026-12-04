-- =============================================================================
-- 아기별 지도 — 업데이트: 생활 백과(수유·수면·건강·돌봄) 테이블 + 샘플 콘텐츠 (자동 생성 파일, 직접 수정하지 마세요)
-- 대상: setup_all.sql 을 이미 실행해 운영 중인 Supabase 프로젝트
-- 사용: Supabase Dashboard → SQL Editor → New query → 이 파일 전체 붙여넣기 → Run (한 번만)
-- 포함: supabase/migrations/20261204000000_care_guides.sql, supabase/seed_care.sql
-- =============================================================================

-- ───────── supabase/migrations/20261204000000_care_guides.sql ─────────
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


-- ───────── supabase/seed_care.sql ─────────
-- =============================================================================
-- 생활 백과(care_guides) SEED — 수유 · 수면 · 건강 · 돌봄
--
-- ⚠️ 모든 항목은 샘플 데이터(is_sample = true)이며 전문가 검토 전이다.
--   * 일반적인 육아 안내 수준으로만 작성했고, 약 용량·진단 기준은 적지 않는다.
--   * "이럴 땐 진료 상담"(see_doctor)은 병원에 연락할 신호만 적는다.
--   * 공개 전 소아청소년과 전문의 검토 후 관리자 페이지에서 검토일 입력, 샘플 해제.
-- 여러 번 실행해도 안전하도록 slug 기준 upsert 를 사용한다.
-- =============================================================================

insert into public.care_guides (slug, category, title, emoji, min_month, max_month, summary, tips, see_doctor, sort_order, is_sample) values
  -- ───────── 수유 ─────────
  ('feeding-newborn', 'feeding', '신생아 수유 리듬', '🍼', 0, 0,
   '첫 달에는 하루 8~12번 정도, 아기가 배고픈 신호를 보낼 때마다 먹이는 경우가 많아요.',
   array['입을 오물거리거나 손을 빠는 것은 배고픔 신호일 수 있어요. 울기 전에 알아차리면 수유가 수월해요.', '먹는 중간과 끝에 트림을 시켜 주세요.', '하루 젖은 기저귀 개수로 잘 먹고 있는지 가늠해 볼 수 있어요.', '분유는 제품에 적힌 조유 방법과 물 양을 그대로 지켜요.'],
   array['젖은 기저귀가 눈에 띄게 줄었을 때', '먹을 때마다 뿜듯이 토하거나, 토에 초록색이 섞일 때', '잘 깨지 않고 먹으려 하지 않을 때'],
   10, true),
  ('feeding-rhythm', 'feeding', '수유 간격이 자리 잡는 시기', '🍼', 1, 3,
   '한 번에 먹는 양이 늘면서 수유 간격이 조금씩 길어질 수 있어요. 아기마다 리듬은 달라요.',
   array['시계보다 아기의 배고픔·배부름 신호를 먼저 봐 주세요.', '고개를 돌리거나 젖꼭지를 밀어내면 그만 먹고 싶다는 신호일 수 있어요.', '급성장기에는 며칠 동안 더 자주 먹으려 할 수 있어요.'],
   array['몸무게가 잘 늘지 않는 것 같을 때', '수유 때마다 심하게 보채고 몸을 뒤로 젖힐 때'],
   20, true),
  ('feeding-before-solids', 'feeding', '이유식 시작 준비', '🥄', 4, 6,
   '이유식은 보통 생후 6개월 전후에 시작해요. 이 시기의 주된 영양은 여전히 모유나 분유예요.',
   array['목을 잘 가누고, 받쳐 주면 앉을 수 있고, 음식에 관심을 보이는지 살펴보세요.', '시작 시기는 영유아 검진 때 소아과와 상의해 정하면 좋아요.', '숟가락과 앉을 의자를 미리 준비해 두면 첫날이 수월해요.'],
   '{}',
   30, true),
  ('feeding-with-solids', 'feeding', '수유와 이유식 함께하기', '🥣', 7, 9,
   '이유식 양이 늘어도 모유·분유는 여전히 중요한 영양원이에요. 이유식 후에 수유를 이어가는 경우가 많아요.',
   array['빨대컵이나 컵으로 물 마시기를 조금씩 연습해 볼 수 있어요.', '새 재료는 한 가지씩, 며칠 간격을 두고 시도하면 반응을 살피기 쉬워요.', '먹는 양은 날마다 달라요. 억지로 다 먹이지 않아도 괜찮아요.'],
   array['새 음식을 먹은 뒤 두드러기, 입술·눈 부기, 구토가 생겼을 때', '숨쉬기 힘들어하면 즉시 119에 연락해요'],
   40, true),
  ('feeding-toward-one', 'feeding', '첫돌을 향한 식사 리듬', '🍽️', 10, 12,
   '하루 세 끼 이유식과 간식으로 리듬이 바뀌어 가는 시기예요. 가족 식탁에 함께 앉는 연습을 해 보세요.',
   array['생우유는 보통 돌 이후에 시작해요. 시기는 소아과와 상의하세요.', '꿀은 돌 전에는 주지 않아요.', '손으로 집어 먹는 핑거푸드로 스스로 먹는 즐거움을 느끼게 해 주세요.', '간은 하지 않거나 아주 약하게 해요.'],
   '{}',
   50, true),

  -- ───────── 수면 ─────────
  ('sleep-safe-basics', 'sleep', '안전한 잠자리 기본', '🛏️', 0, 12,
   '잘 때는 항상 등을 대고, 단단하고 평평한 아기 침대에 혼자 눕혀요. 부모와 같은 방, 다른 잠자리를 권해요.',
   array['베개, 두꺼운 이불, 인형, 범퍼는 잠자리에 두지 않아요.', '덥지 않게 입히고, 실내가 너무 따뜻하지 않게 해 주세요.', '소파나 어른 침대에서 아기를 안고 잠들지 않도록 주의해요.'],
   '{}',
   10, true),
  ('sleep-day-night', 'sleep', '밤낮 구분 도와주기', '🌙', 0, 3,
   '신생아는 하루 대부분을 자고, 밤낮 구분이 없어요. 낮엔 밝게, 밤엔 어둡고 조용하게 해 주면 리듬을 익히는 데 도움이 돼요.',
   array['밤중 수유는 불을 어둡게 하고 말을 아껴요.', '낮잠 시간에도 커튼을 완전히 닫지 않아도 괜찮아요.', '깨어 있는 시간이 짧으니, 하품이나 눈 비비기 같은 졸림 신호를 살펴보세요.'],
   '{}',
   20, true),
  ('sleep-swaddle-stop', 'sleep', '속싸개 졸업 시기', '🧸', 2, 4,
   '아기가 뒤집으려는 모습을 보이기 시작하면 속싸개는 그만 쓰는 것이 안전해요.',
   array['팔이 자유로운 수면조끼나 슬리핑백으로 바꿔 볼 수 있어요.', '처음 며칠은 잠들기 어려워할 수 있어요. 잠자리 의식을 일정하게 유지해 주세요.'],
   '{}',
   30, true),
  ('sleep-routine', 'sleep', '잠자리 의식 만들기', '🛁', 4, 6,
   '목욕 → 수유 → 자장가처럼 매일 같은 순서를 반복하면 아기가 잘 시간이 되었다는 것을 알아차리기 쉬워요.',
   array['졸려하지만 아직 깨어 있을 때 눕혀 보는 연습을 해 볼 수 있어요.', '이 시기에 밤잠이 갑자기 흐트러지는 일이 흔해요. 대개 일시적이에요.', '낮잠은 하루 3번 정도인 경우가 많지만 아기마다 달라요.'],
   '{}',
   40, true),
  ('sleep-nap-transition', 'sleep', '낮잠이 줄어드는 시기', '😴', 7, 12,
   '낮잠이 하루 2번으로 줄어드는 아기가 많아요. 분리불안으로 밤에 자주 깨는 시기이기도 해요.',
   array['잠들기 전 충분히 안아 주고, 같은 인사말로 마무리해 보세요.', '서기 연습을 하느라 침대에서 일어서기도 해요. 낮에 앉는 연습을 많이 하면 도움이 될 수 있어요.', '침대에 매달린 장난감이나 끈은 치워 주세요.'],
   '{}',
   50, true),

  -- ───────── 건강 ─────────
  ('health-fever-young', 'health', '3개월 미만 아기의 열', '🌡️', 0, 2,
   '생후 3개월 미만 아기는 열이 나면 다른 증상이 없어도 바로 진료를 받는 것이 권장돼요.',
   array['체온계로 재고, 잰 시간과 온도를 기록해 두세요.', '두껍게 싸매지 말고 가볍게 입혀요.', '이 시기에는 집에서 해열제를 먼저 쓰기보다 의료진과 먼저 상의해요.'],
   array['체온이 38.0°C 이상일 때 (생후 3개월 미만은 바로 진료)', '축 늘어지거나 잘 먹지 않을 때', '숨쉬기 힘들어하거나 입술이 파래 보이면 즉시 119'],
   10, true),
  ('health-jaundice', 'health', '신생아 황달 살펴보기', '🌤️', 0, 0,
   '생후 며칠 사이 피부나 눈 흰자가 노랗게 보이는 신생아 황달은 흔해요. 대부분 저절로 좋아지지만 지켜봐야 해요.',
   array['밝은 자연광에서 피부와 눈 흰자 색을 살펴보세요.', '잘 먹는지, 기저귀가 잘 젖는지 함께 확인해요.'],
   array['노란 기운이 배나 다리까지 퍼질 때', '2주가 지나도 노란 기운이 계속될 때', '대변 색이 흰색·회색·연한 노란색일 때'],
   20, true),
  ('health-stool', 'health', '대변 색과 횟수', '🧷', 0, 12,
   '대변 횟수와 색은 아기마다, 먹는 것에 따라 크게 달라요. 노랑·초록·갈색은 흔한 색이에요.',
   array['모유 먹는 아기는 하루 여러 번 보거나 며칠씩 안 보기도 해요.', '이유식을 시작하면 색과 냄새, 굳기가 달라질 수 있어요.', '평소와 다른 변은 사진을 찍어 두면 진료 때 도움이 돼요.'],
   array['대변이 흰색·회색·아주 연한 노란색일 때', '피가 섞이거나 검은색 변이 나올 때 (철분제 복용 중이 아니라면)', '설사가 계속되고 기저귀가 잘 젖지 않을 때'],
   30, true),
  ('health-diaper-rash', 'health', '기저귀 발진', '🩹', 0, 12,
   '기저귀 부분이 빨갛게 되는 일은 흔해요. 자주 갈아 주고 잘 말려 주는 것이 기본이에요.',
   array['기저귀를 자주 갈고, 물로 씻은 뒤 톡톡 두드려 말려요.', '잠시 기저귀를 벗겨 두는 시간을 가져 보세요.', '보습·보호 크림은 얇게 발라요.'],
   array['며칠이 지나도 좋아지지 않거나 점점 퍼질 때', '물집, 진물, 고름이 생길 때', '열이 함께 날 때'],
   40, true),
  ('health-teething', 'health', '이가 나는 시기', '🦷', 4, 12,
   '첫니는 생후 6개월 전후에 나는 경우가 많지만, 더 이르거나 늦기도 해요. 침이 늘고 물고 싶어할 수 있어요.',
   array['깨끗하게 씻은 치아발육기를 쥐여 주세요. 차갑게 하되 얼리지는 않아요.', '침으로 턱이 짓무르지 않게 자주 닦아 주세요.', '목걸이·팔찌형 치아발육기는 질식 위험이 있어 피해요.'],
   array['이 나는 시기에 높은 열이나 설사가 생기면 다른 원인일 수 있으니 진료를 받아요'],
   50, true),
  ('health-cold-fever', 'health', '감기와 열이 날 때', '🤧', 3, 12,
   '바깥 활동이 늘면서 감기에 걸리는 일이 생겨요. 아기의 컨디션(잘 먹고, 잘 놀고, 소변을 잘 보는지)이 숫자만큼 중요해요.',
   array['수분 섭취를 평소보다 신경 써 주세요.', '해열제는 처방이나 약사 안내에 따라 아기 체중에 맞는 용량만 사용해요.', '코가 막히면 식염수와 흡입기로 부드럽게 도와줄 수 있어요.'],
   array['생후 6개월 미만 아기에게 열이 날 때는 먼저 소아과에 연락해 상의해요', '열이 2~3일 넘게 계속될 때', '숨을 빠르게 쉬거나 갈비뼈 사이가 쑥쑥 들어갈 때', '소변량이 크게 줄었을 때', '경련을 하면 즉시 119'],
   60, true),

  -- ───────── 돌봄 ─────────
  ('care-bath-cord', 'care', '첫 목욕과 배꼽 관리', '🛁', 0, 1,
   '탯줄이 떨어지기 전에는 짧게 씻기고, 배꼽 주변을 깨끗하고 마른 상태로 유지해요.',
   array['물 온도는 팔꿈치 안쪽으로 먼저 확인해요.', '목욕은 5~10분 정도로 짧게 해도 충분해요.', '기저귀는 배꼽 아래로 접어 채우면 잘 말라요.'],
   array['배꼽 주변이 빨갛게 붓거나 고름·냄새가 날 때', '탯줄이 떨어진 뒤에도 피나 진물이 계속 날 때'],
   10, true),
  ('care-nails', 'care', '손톱 깎기', '✂️', 0, 12,
   '아기 손톱은 빨리 자라 얼굴을 긁기 쉬워요. 아기용 손톱깎이나 줄로 자주 다듬어 주세요.',
   array['잠들었을 때 밝은 곳에서 하면 수월해요.', '손가락 끝 살을 눌러 손톱과 떨어뜨린 뒤 깎아요.', '모서리는 둥글게 다듬어 주세요.'],
   '{}',
   20, true),
  ('care-oral', 'care', '입속 관리와 첫 양치', '🪥', 0, 12,
   '이가 나기 전에는 젖은 거즈로 잇몸을 닦아 주고, 첫니가 나면 아기 칫솔로 양치를 시작해요.',
   array['첫니가 나면 불소 치약을 쌀알만큼 묻혀 하루 2번 닦아 주세요.', '젖병을 문 채로 잠드는 습관은 충치 위험을 높일 수 있어요.', '첫 치과 검진은 첫니가 난 뒤나 첫돌 무렵에 받아 보세요.'],
   '{}',
   30, true),
  ('care-outing', 'care', '외출과 햇볕', '☀️', 0, 12,
   '어린 아기는 피부가 얇아 햇볕에 약해요. 그늘, 모자, 얇은 긴 옷으로 먼저 가려 주세요.',
   array['생후 6개월 전에는 직사광선을 피하는 것을 먼저 신경 써요.', '여름 차 안에는 아기를 잠시라도 혼자 두지 않아요.', '겨울에는 카시트에 태우기 전 두꺼운 외투를 벗겨요.'],
   '{}',
   40, true),
  ('care-checkups', 'care', '영유아 건강검진 챙기기', '📋', 0, 12,
   '국가 영유아 건강검진은 정해진 시기마다 받을 수 있어요. 발달과 성장을 전문가와 함께 확인하는 좋은 기회예요.',
   array['검진 시기와 대상은 국민건강보험공단 안내에서 확인하세요.', '궁금했던 점을 미리 메모해 가면 좋아요.', '성장 기록과 접종 기록을 함께 챙겨 가세요.'],
   '{}',
   50, true)
on conflict (slug) do update set
  category = excluded.category,
  title = excluded.title,
  emoji = excluded.emoji,
  min_month = excluded.min_month,
  max_month = excluded.max_month,
  summary = excluded.summary,
  tips = excluded.tips,
  see_doctor = excluded.see_doctor,
  sort_order = excluded.sort_order,
  is_sample = excluded.is_sample;

-- 출처: 샘플 편집팀 + AAP HealthyChildren.org
insert into public.content_source_relations (source_id, content_type, content_id)
select c.source_id::uuid, 'care_guide', c.id
from (
  select '00000000-0000-4000-8000-000000000005' as source_id, id from public.care_guides
  union all select '00000000-0000-4000-8000-000000000004', id from public.care_guides
) as c(source_id, id)
on conflict (source_id, content_type, content_id) do nothing;
