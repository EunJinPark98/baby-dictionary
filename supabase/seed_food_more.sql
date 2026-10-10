-- =============================================================================
-- 이유식 콘텐츠 추가 (샘플 데이터, is_sample = true)
--
-- ⚠️ 전문가 검토 전 샘플 데이터입니다. 공개 전 영양사·소아청소년과 자문으로 검토한 뒤
--    is_sample = false 와 reviewed_at 을 설정하세요.
-- 기존 seed.sql 을 실행한 프로젝트에서 이 파일만 추가로 실행하면 됩니다. 여러 번 실행해도 안전해요.
-- (Supabase Dashboard → SQL Editor → New query → 붙여넣기 → Run)
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 재료 도감
-- -----------------------------------------------------------------------------
insert into public.foods (slug, name, emoji, category, recommended_from_month, description, nutrition, preparation, pairings, allergy_note, is_common_allergen, is_pantry_staple, sort_order, is_sample) values
  ('barley', '보리', '🌾', 'grain', 7, '쌀에 섞어 고소한 맛을 더하는 곡물이에요.', '탄수화물, 식이섬유', '충분히 불린 뒤 곱게 갈거나 푹 끓여 부드럽게 만들어요. 처음에는 쌀에 조금만 섞어요.', array['rice', 'pumpkin', 'beef'], '보리에는 글루텐이 들어 있어요. 처음에는 소량으로 시도하고 반응을 살펴보세요.', false, false, 270, true),
  ('quinoa', '퀴노아', '🌱', 'grain', 8, '톡톡 씹히는 작은 알곡이에요.', '식물성 단백질, 식이섬유', '여러 번 문질러 씻어 쓴맛(사포닌)을 없애고 푹 익혀요. 쌀과 섞어 진밥으로 써요.', array['rice', 'carrot', 'zucchini'], '', false, false, 280, true),
  ('wheat-noodle', '아기 국수', '🍜', 'grain', 9, '무염 아기용 국수를 짧게 잘라 써요.', '탄수화물', '무염 제품을 골라 푹 삶고 찬물에 헹군 뒤 1~2cm 길이로 잘라요.', array['beef', 'zucchini', 'egg'], '밀은 흔한 알레르기 유발 식품이에요. 처음에는 소량으로, 오전에 시도하고 반응을 살펴보세요.', true, false, 290, true),
  ('bok-choy', '청경채', '🥬', 'vegetable', 6, '부드러운 잎채소로 초기·중기에 자주 써요.', '비타민 C, 칼슘, 엽산', '잎 부분을 깨끗이 씻어 데친 뒤 곱게 다져요. 줄기는 중기 이후에 써요.', array['beef', 'tofu', 'rice'], '', false, false, 300, true),
  ('napa-cabbage', '배추', '🥬', 'vegetable', 6, '익히면 달큰하고 부드러워요.', '비타민 C, 수분, 식이섬유', '연한 속잎을 골라 푹 익히고 곱게 다져요.', array['beef', 'tofu', 'pollock'], '', false, false, 310, true),
  ('paprika', '파프리카', '🫑', 'vegetable', 7, '색이 고운 채소로 단맛이 있어요.', '비타민 C, 베타카로틴', '씨와 껍질을 벗기고(데치면 잘 벗겨져요) 익혀서 다져요.', array['chicken', 'beef', 'egg'], '', false, false, 320, true),
  ('eggplant', '가지', '🍆', 'vegetable', 7, '익히면 아주 부드러워지는 채소예요.', '수분, 식이섬유', '껍질을 벗기고 쪄서 곱게 다져요.', array['beef', 'tofu'], '', false, false, 330, true),
  ('pea', '완두콩', '🫛', 'vegetable', 7, '달콤하고 고소한 콩이에요.', '식물성 단백질, 식이섬유', '푹 삶아 껍질을 벗기고 곱게 으깨요. 통째로 주지 않아요.', array['potato', 'rice', 'chicken'], '', false, false, 340, true),
  ('corn', '옥수수', '🌽', 'vegetable', 8, '달콤한 맛으로 수프에 잘 어울려요.', '탄수화물, 식이섬유', '알갱이를 푹 익혀 곱게 간 뒤 체에 걸러 껍질을 없애요. 통 알갱이는 주지 않아요.', array['potato', 'cheese'], '', false, false, 350, true),
  ('tomato', '토마토', '🍅', 'vegetable', 8, '새콤달콤한 맛으로 진밥에 색을 더해요.', '비타민 C, 리코펜', '칼집을 내 데친 뒤 껍질과 씨를 없애고 익혀서 다져요.', array['egg', 'beef', 'rice'], '토마토는 국내 알레르기 유발물질 표시 대상이에요. 입 주변이 붉어질 수 있으니 처음에는 소량으로 익혀서 시도해 보세요.', true, false, 360, true),
  ('cucumber', '오이', '🥒', 'vegetable', 8, '수분이 많고 시원한 맛이에요.', '수분, 비타민 K', '껍질과 씨를 없애고 살짝 익혀 다지거나 곱게 갈아요.', array['chicken', 'tofu'], '', false, false, 370, true),
  ('seaweed', '미역', '🌊', 'vegetable', 9, '부드럽게 불려 국이나 진밥에 써요.', '요오드, 칼슘, 식이섬유', '염분이 없는 건미역을 불린 뒤 여러 번 헹궈 짠기를 빼고, 푹 익혀 아주 잘게 다져요. 소량만 써요.', array['beef', 'rice'], '', false, false, 380, true),
  ('peach', '복숭아', '🍑', 'fruit', 7, '달콤하고 부드러운 과일이에요.', '수분, 비타민 C', '껍질과 씨를 없애고 익히거나 잘 익은 과육을 곱게 으깨요.', array['yogurt', 'oat'], '복숭아는 국내 알레르기 유발물질 표시 대상이에요. 처음에는 익혀서 소량으로 시도하고 반응을 살펴보세요.', true, false, 390, true),
  ('blueberry', '블루베리', '🫐', 'fruit', 8, '작고 새콤달콤한 베리예요.', '안토시아닌, 비타민 C, 식이섬유', '깨끗이 씻어 반드시 으깨거나 갈아서 줘요. 통째로 주면 목에 걸릴 수 있어요.', array['yogurt', 'banana', 'oat'], '', false, false, 400, true),
  ('strawberry', '딸기', '🍓', 'fruit', 9, '향긋하고 달콤한 과일이에요.', '비타민 C, 식이섬유', '꼭지를 떼고 깨끗이 씻어 으깨거나 작게 잘라요.', array['yogurt', 'banana'], '입 주변이 붉어지는 경우가 있어요. 처음에는 소량으로 시도하고 반응을 살펴보세요.', false, false, 410, true),
  ('watermelon', '수박', '🍉', 'fruit', 8, '수분이 많아 여름 간식으로 좋아요.', '수분, 비타민 A', '씨를 꼼꼼히 없애고 과육을 으깨거나 작게 잘라요.', array['banana'], '', false, false, 420, true),
  ('plum', '자두', '🟣', 'fruit', 7, '새콤달콤한 여름 과일이에요.', '식이섬유, 비타민 C', '껍질과 씨를 없애고 익혀서 곱게 갈아요.', array['apple', 'yogurt'], '', false, false, 430, true),
  ('tangerine', '귤', '🍊', 'fruit', 9, '상큼한 겨울 과일이에요.', '비타민 C', '속껍질과 씨를 없애고 과육만 으깨요. 산도가 있어 소량으로 시작해요.', array['yogurt', 'apple'], '', false, false, 440, true),
  ('pork', '돼지고기', '🐖', 'meat', 8, '기름기 적은 안심 부위를 써요.', '단백질, 비타민 B1, 아연', '안심을 골라 기름과 힘줄을 없애고 완전히 익혀 곱게 다져요.', array['cabbage', 'onion', 'potato'], '돼지고기는 국내 알레르기 유발물질 표시 대상이에요. 처음에는 소량으로 시도하고 반응을 살펴보세요.', true, false, 450, true),
  ('pollock', '동태살', '🐟', 'fish', 7, '담백한 흰살생선이에요.', '단백질', '뼈와 껍질을 꼼꼼히 없애고 익혀서 으깨요.', array['radish', 'napa-cabbage', 'potato'], '생선은 흔한 알레르기 유발 식품 중 하나예요. 처음에는 소량으로, 오전에 시도하고 반응을 살펴보세요.', true, false, 460, true),
  ('flatfish', '가자미', '🐠', 'fish', 7, '살이 부드럽고 담백한 흰살생선이에요.', '단백질', '뼈와 껍질을 꼼꼼히 없애고 쪄서 으깨요.', array['zucchini', 'potato', 'rice'], '생선은 흔한 알레르기 유발 식품 중 하나예요. 처음에는 소량으로 시도하고 반응을 살펴보세요.', true, false, 470, true),
  ('black-bean', '검은콩', '⚫', 'soy', 9, '고소한 콩으로 진밥에 섞어 써요.', '식물성 단백질, 식이섬유', '충분히 불려 푹 삶은 뒤 껍질을 벗기고 곱게 으깨요. 통째로 주지 않아요.', array['rice', 'pumpkin'], '콩(대두)은 알레르기 유발 식품 중 하나예요. 처음에는 소량으로 시도하고 반응을 살펴보세요.', true, false, 480, true)
on conflict (slug) do update set
  name = excluded.name, emoji = excluded.emoji, category = excluded.category,
  recommended_from_month = excluded.recommended_from_month, description = excluded.description,
  nutrition = excluded.nutrition, preparation = excluded.preparation, pairings = excluded.pairings,
  allergy_note = excluded.allergy_note, is_common_allergen = excluded.is_common_allergen,
  is_pantry_staple = excluded.is_pantry_staple, sort_order = excluded.sort_order, is_sample = excluded.is_sample;

-- -----------------------------------------------------------------------------
-- 레시피 (모두 간을 하지 않아요)
-- -----------------------------------------------------------------------------
insert into public.recipes (slug, title, emoji, min_month, max_month, description, servings, texture, cook_minutes, extra_ingredients, steps, allergy_note, sort_order, is_sample) values
  -- 초기
  ('sweet-potato-porridge', '고구마미음', '🍠', 5, 7, '달콤한 고구마로 만드는 부드러운 미음이에요.', '약 3회분', '곱게 갈아 거른 미음', 30, array['물 250ml'], array['쌀을 30분 이상 불려요.', '고구마는 쪄서 껍질을 벗기고 으깨요.', '불린 쌀과 고구마를 물과 함께 곱게 갈아요.', '약불에서 저어가며 끓이고 체에 한 번 걸러요.'], '', 140, true),
  ('zucchini-porridge', '애호박미음', '🥒', 5, 6, '순한 애호박으로 만드는 초기 미음이에요.', '약 3회분', '곱게 갈아 거른 미음', 25, array['물 250ml'], array['쌀을 30분 이상 불려요.', '애호박은 씨를 빼고 쪄요.', '쌀과 애호박을 물과 함께 곱게 갈아요.', '약불에서 저어가며 끓여요.'], '', 150, true),
  ('potato-porridge', '감자미음', '🥔', 5, 6, '담백하고 포근한 감자 미음이에요.', '약 3회분', '곱게 갈아 거른 미음', 25, array['물 250ml'], array['쌀을 30분 이상 불려요.', '감자는 껍질과 싹을 없애고 쪄요.', '쌀과 감자를 물과 함께 곱게 갈아요.', '약불에서 저어가며 끓여요.'], '', 160, true),
  ('broccoli-porridge', '브로콜리미음', '🥦', 5, 7, '브로콜리 송이만 써서 만드는 미음이에요.', '약 3회분', '곱게 갈아 거른 미음', 25, array['물 250ml'], array['쌀을 30분 이상 불려요.', '브로콜리 송이를 데쳐요.', '쌀과 브로콜리를 물과 함께 곱게 갈아요.', '약불에서 끓이고 체에 걸러요.'], '', 170, true),
  ('pear-puree', '배 퓨레', '🍐', 6, 8, '촉촉하고 달콤한 간식 퓨레예요.', '약 2회분', '곱게 간 퓨레', 15, array[]::text[], array['배 껍질과 씨를 없애요.', '찜기에 쪄서 부드럽게 만들어요.', '곱게 갈아요.'], '', 180, true),
  ('beef-bok-choy', '소고기 청경채죽', '🥬', 6, 8, '소고기와 청경채 잎으로 만드는 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 또는 소고기 육수 300ml'], array['불린 쌀을 굵게 갈아요.', '소고기는 핏물을 빼고 익혀 잘게 다져요.', '청경채 잎은 데쳐서 곱게 다져요.', '모든 재료를 넣고 약불에서 저어가며 끓여요.'], '', 190, true),
  ('avocado-banana', '아보카도 바나나 퓨레', '🥑', 6, 9, '불 없이 바로 만드는 간식이에요.', '1~2회분', '부드럽게 으깬 퓨레', 5, array[]::text[], array['잘 익은 아보카도 과육을 떠내요.', '바나나와 함께 곱게 으깨요.', '먹기 직전에 만들어 바로 먹여요.'], '', 200, true),
  ('sweet-potato-apple', '고구마 사과 매시', '🍎', 6, 9, '고구마의 단맛과 사과의 상큼함이 어울려요.', '약 2회분', '부드럽게 으깬 매시', 20, array[]::text[], array['고구마는 쪄서 껍질을 벗겨요.', '사과는 껍질과 씨를 없애고 쪄요.', '함께 곱게 으깨요.'], '', 210, true),
  -- 중기
  ('beef-napa-cabbage', '소고기 배추죽', '🥬', 7, 9, '달큰한 배추 속잎과 소고기 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 또는 소고기 육수 300ml'], array['불린 쌀을 굵게 갈아요.', '소고기는 핏물을 빼고 익혀 다져요.', '배추 속잎은 푹 익혀 다져요.', '모든 재료를 넣고 저어가며 끓여요.'], '', 220, true),
  ('chicken-pumpkin', '닭고기 단호박죽', '🎃', 7, 9, '담백한 닭안심과 달콤한 단호박의 조합이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 300ml'], array['닭안심은 힘줄을 없애고 삶아 다져요.', '단호박은 쪄서 껍질을 벗기고 으깨요.', '불린 쌀과 함께 넣고 끓여요.'], '', 230, true),
  ('pollock-radish', '동태살 무죽', '🐟', 7, 9, '담백한 동태살과 달큰한 무로 만든 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 300ml'], array['동태살은 뼈와 껍질을 꼼꼼히 없애고 익혀 으깨요.', '무는 푹 익혀 잘게 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '생선을 처음 먹는다면 다른 새 재료 없이 소량으로 시작해 보세요.', 240, true),
  ('flatfish-zucchini', '가자미 애호박죽', '🐠', 7, 9, '부드러운 가자미살과 애호박 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 300ml'], array['가자미는 쪄서 뼈와 껍질을 꼼꼼히 없애요.', '애호박은 씨를 빼고 익혀 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '생선을 처음 먹는다면 다른 새 재료 없이 소량으로 시작해 보세요.', 250, true),
  ('beef-spinach', '소고기 시금치죽', '🌿', 7, 9, '시금치 잎과 소고기로 만든 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 300ml'], array['소고기는 핏물을 빼고 익혀 다져요.', '시금치 잎은 데쳐 찬물에 헹군 뒤 곱게 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '', 260, true),
  ('tofu-bok-choy', '두부 청경채죽', '⬜', 7, 9, '부드러운 두부와 청경채 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 25, array['물 300ml'], array['두부는 데쳐서 으깨요.', '청경채 잎은 데쳐서 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '두부(대두)를 처음 먹는다면 다른 새 재료 없이 소량으로 시작해 보세요.', 270, true),
  ('pea-potato', '완두콩 감자죽', '🫛', 7, 9, '고소한 완두콩과 감자로 만든 죽이에요.', '약 3회분', '작은 알갱이가 있는 죽', 35, array['물 300ml'], array['완두콩은 푹 삶아 껍질을 벗기고 으깨요.', '감자는 쪄서 으깨요.', '불린 쌀과 함께 넣고 끓여요.'], '', 280, true),
  ('peach-puree', '복숭아 퓨레', '🍑', 7, 9, '달콤한 복숭아 간식 퓨레예요.', '약 2회분', '곱게 간 퓨레', 10, array[]::text[], array['복숭아 껍질과 씨를 없애요.', '살짝 쪄서 곱게 갈아요.'], '복숭아를 처음 먹는다면 익혀서 소량으로 시작해 보세요.', 290, true),
  ('plum-puree', '자두 퓨레', '🟣', 7, 9, '새콤달콤한 자두 간식이에요.', '약 2회분', '곱게 간 퓨레', 10, array[]::text[], array['자두 껍질과 씨를 없애요.', '살짝 익혀 곱게 갈아요.'], '', 300, true),
  ('beef-eggplant', '소고기 가지죽', '🍆', 8, 10, '부드럽게 익힌 가지와 소고기 죽이에요.', '약 3회분', '알갱이가 있는 죽', 35, array['물 300ml'], array['소고기는 핏물을 빼고 익혀 다져요.', '가지는 껍질을 벗기고 쪄서 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '', 310, true),
  ('salmon-potato', '연어 감자죽', '🍣', 8, 10, '부드러운 연어살과 감자로 만든 죽이에요.', '약 3회분', '알갱이가 있는 죽', 35, array['물 300ml'], array['연어는 뼈와 껍질을 없애고 완전히 익혀 으깨요.', '감자는 쪄서 으깨요.', '브로콜리를 넣는다면 데쳐서 다져요.', '불린 쌀과 함께 넣고 끓여요.'], '생선을 처음 먹는다면 다른 새 재료 없이 소량으로 시작해 보세요.', 320, true),
  ('barley-pumpkin', '보리 단호박죽', '🌾', 8, 10, '고소한 보리와 달콤한 단호박 죽이에요.', '약 3회분', '알갱이가 있는 죽', 40, array['물 350ml'], array['보리와 쌀을 충분히 불려요.', '단호박은 쪄서 껍질을 벗기고 으깨요.', '보리와 쌀을 굵게 갈아 단호박과 함께 푹 끓여요.'], '보리를 처음 먹는다면 쌀에 조금만 섞어 시작해 보세요.', 330, true),
  -- 후기
  ('egg-steam', '채소 달걀찜', '🥚', 9, 12, '폭신한 달걀찜에 채소를 더했어요.', '약 2회분', '부드러운 찜', 20, array['물 60ml'], array['당근과 애호박을 아주 잘게 다져 익혀요.', '달걀을 풀어 물과 섞고 체에 걸러요.', '채소를 넣고 중약불에서 속까지 완전히 익혀요.'], '달걀을 처음 먹는다면 완전히 익힌 것을 소량으로 시작해 보세요.', 340, true),
  ('blueberry-yogurt', '블루베리 요거트', '🫐', 9, 12, '플레인 요거트에 으깬 블루베리를 섞은 간식이에요.', '1회분', '부드러운 요거트', 5, array[]::text[], array['블루베리를 깨끗이 씻어 곱게 으깨요.', '무가당 플레인 요거트에 섞어요.'], '요거트(우유)를 처음 먹는다면 소량으로 시작해 보세요.', 350, true),
  ('pork-cabbage-rice', '돼지고기 양배추 진밥', '🐖', 9, 12, '돼지 안심과 양배추로 만든 진밥이에요.', '약 2회분', '무른 진밥', 30, array['물 200ml'], array['돼지 안심은 기름과 힘줄을 없애고 완전히 익혀 다져요.', '양배추와 양파는 잘게 다져요.', '진밥에 모든 재료와 물을 넣고 푹 끓여요.'], '돼지고기를 처음 먹는다면 소량으로 시작해 보세요.', 360, true),
  ('chicken-paprika-rice', '닭고기 파프리카 진밥', '🫑', 10, 12, '알록달록한 파프리카와 닭고기 진밥이에요.', '약 2회분', '무른 진밥', 30, array['물 200ml'], array['닭안심은 삶아 잘게 다져요.', '파프리카는 껍질과 씨를 없애고 다져요.', '진밥에 모든 재료와 물을 넣고 푹 끓여요.'], '', 370, true),
  ('tomato-egg-rice', '토마토 달걀 진밥', '🍅', 10, 12, '새콤한 토마토와 달걀로 만든 한 그릇이에요.', '약 2회분', '무른 진밥', 25, array['물 150ml'], array['토마토는 데쳐 껍질과 씨를 없애고 다져요.', '진밥에 토마토와 물을 넣고 끓여요.', '달걀을 풀어 넣고 속까지 완전히 익혀요.'], '토마토와 달걀을 처음 먹는다면 각각 따로, 소량으로 먼저 시도해 보세요.', 380, true),
  ('beef-seaweed-rice', '소고기 미역 진밥', '🌊', 10, 12, '부드럽게 다진 미역과 소고기 진밥이에요.', '약 2회분', '무른 진밥', 30, array['물 또는 소고기 육수 200ml'], array['건미역을 불려 여러 번 헹구고 아주 잘게 다져요.', '소고기는 핏물을 빼고 익혀 다져요.', '진밥에 모든 재료와 물을 넣고 푹 끓여요.'], '', 390, true),
  ('quinoa-veggie-rice', '퀴노아 채소 진밥', '🌱', 10, 12, '톡톡 씹히는 퀴노아와 채소 진밥이에요.', '약 2회분', '무른 진밥', 30, array['물 200ml'], array['퀴노아는 여러 번 문질러 씻어요.', '당근과 애호박을 잘게 다져요.', '쌀·퀴노아·채소를 물과 함께 푹 끓여 진밥으로 만들어요.'], '', 400, true),
  ('corn-potato-soup', '옥수수 감자 수프', '🌽', 10, 12, '달콤하고 부드러운 수프예요.', '약 2회분', '곱게 간 수프', 25, array['물 200ml'], array['옥수수 알갱이와 감자를 푹 익혀요.', '곱게 갈아 체에 걸러 옥수수 껍질을 없애요.', '약불에 데우고, 아기치즈를 넣는다면 조금만 녹여요.'], '아기치즈(우유)를 넣는다면 처음에는 소량으로 시도해 보세요.', 410, true),
  ('tofu-beef-patty', '두부 소고기 동그랑땡', '🍘', 11, 12, '손으로 집어 먹는 연습용 무염 동그랑땡이에요.', '약 6~8개', '부드럽게 부친 한입 크기', 30, array[]::text[], array['두부는 물기를 짜서 으깨요.', '소고기, 당근, 양파를 아주 잘게 다져요.', '모두 섞어 납작하고 작게 빚어요.', '약불에서 앞뒤로 속까지 완전히 익혀요.'], '두부(대두)를 처음 먹는다면 소량으로 시작해 보세요.', 420, true),
  ('baby-beef-noodle', '아기 소고기 국수', '🍜', 11, 12, '짧게 자른 아기 국수와 소고기, 애호박이에요.', '1~2회분', '짧게 자른 국수', 25, array['소고기 육수 200ml'], array['무염 아기 국수를 푹 삶아 헹군 뒤 짧게 잘라요.', '소고기와 애호박을 익혀 잘게 다져요.', '육수에 모든 재료를 넣고 한소끔 끓여요.'], '밀을 처음 먹는다면 소량으로, 오전에 시도해 보세요.', 430, true),
  ('black-bean-rice', '검은콩 단호박 진밥', '⚫', 11, 12, '고소한 검은콩과 단호박 진밥이에요.', '약 2회분', '무른 진밥', 35, array['물 200ml'], array['검은콩은 충분히 불려 푹 삶고 껍질을 벗겨 으깨요.', '단호박은 쪄서 으깨요.', '진밥에 모든 재료와 물을 넣고 끓여요.'], '콩(대두)을 처음 먹는다면 소량으로 시작해 보세요.', 440, true)
on conflict (slug) do update set
  title = excluded.title, emoji = excluded.emoji, min_month = excluded.min_month, max_month = excluded.max_month,
  description = excluded.description, servings = excluded.servings, texture = excluded.texture,
  cook_minutes = excluded.cook_minutes, extra_ingredients = excluded.extra_ingredients, steps = excluded.steps,
  allergy_note = excluded.allergy_note, sort_order = excluded.sort_order, is_sample = excluded.is_sample;

-- 레시피 ↔ 재료 (recipe slug, food slug, amount, optional, sort)
insert into public.recipe_ingredients (recipe_id, food_id, amount, is_optional, sort_order)
select r.id, f.id, v.amount, v.is_optional, v.sort_order
from (values
  ('sweet-potato-porridge', 'rice', '불린 쌀 20g', false, 1),
  ('sweet-potato-porridge', 'sweet-potato', '30g', false, 2),
  ('zucchini-porridge', 'rice', '불린 쌀 20g', false, 1),
  ('zucchini-porridge', 'zucchini', '20g', false, 2),
  ('potato-porridge', 'rice', '불린 쌀 20g', false, 1),
  ('potato-porridge', 'potato', '20g', false, 2),
  ('broccoli-porridge', 'rice', '불린 쌀 20g', false, 1),
  ('broccoli-porridge', 'broccoli', '15g', false, 2),
  ('pear-puree', 'pear', '1/2개', false, 1),
  ('beef-bok-choy', 'rice', '불린 쌀 30g', false, 1),
  ('beef-bok-choy', 'beef', '15g', false, 2),
  ('beef-bok-choy', 'bok-choy', '15g', false, 3),
  ('avocado-banana', 'avocado', '1/4개', false, 1),
  ('avocado-banana', 'banana', '1/3개', false, 2),
  ('sweet-potato-apple', 'sweet-potato', '40g', false, 1),
  ('sweet-potato-apple', 'apple', '1/4개', false, 2),
  ('beef-napa-cabbage', 'rice', '불린 쌀 30g', false, 1),
  ('beef-napa-cabbage', 'beef', '15g', false, 2),
  ('beef-napa-cabbage', 'napa-cabbage', '15g', false, 3),
  ('chicken-pumpkin', 'rice', '불린 쌀 30g', false, 1),
  ('chicken-pumpkin', 'chicken', '15g', false, 2),
  ('chicken-pumpkin', 'pumpkin', '20g', false, 3),
  ('pollock-radish', 'rice', '불린 쌀 30g', false, 1),
  ('pollock-radish', 'pollock', '15g', false, 2),
  ('pollock-radish', 'radish', '15g', false, 3),
  ('flatfish-zucchini', 'rice', '불린 쌀 30g', false, 1),
  ('flatfish-zucchini', 'flatfish', '15g', false, 2),
  ('flatfish-zucchini', 'zucchini', '15g', false, 3),
  ('beef-spinach', 'rice', '불린 쌀 30g', false, 1),
  ('beef-spinach', 'beef', '15g', false, 2),
  ('beef-spinach', 'spinach', '10g', false, 3),
  ('tofu-bok-choy', 'rice', '불린 쌀 30g', false, 1),
  ('tofu-bok-choy', 'tofu', '20g', false, 2),
  ('tofu-bok-choy', 'bok-choy', '15g', false, 3),
  ('pea-potato', 'rice', '불린 쌀 30g', false, 1),
  ('pea-potato', 'pea', '15g', false, 2),
  ('pea-potato', 'potato', '20g', false, 3),
  ('peach-puree', 'peach', '1/2개', false, 1),
  ('plum-puree', 'plum', '1개', false, 1),
  ('beef-eggplant', 'rice', '불린 쌀 30g', false, 1),
  ('beef-eggplant', 'beef', '15g', false, 2),
  ('beef-eggplant', 'eggplant', '20g', false, 3),
  ('salmon-potato', 'rice', '불린 쌀 30g', false, 1),
  ('salmon-potato', 'salmon', '15g', false, 2),
  ('salmon-potato', 'potato', '20g', false, 3),
  ('salmon-potato', 'broccoli', '10g', true, 4),
  ('barley-pumpkin', 'rice', '불린 쌀 20g', false, 1),
  ('barley-pumpkin', 'barley', '불린 보리 10g', false, 2),
  ('barley-pumpkin', 'pumpkin', '30g', false, 3),
  ('egg-steam', 'egg', '1개', false, 1),
  ('egg-steam', 'carrot', '10g', false, 2),
  ('egg-steam', 'zucchini', '10g', true, 3),
  ('blueberry-yogurt', 'yogurt', '50g', false, 1),
  ('blueberry-yogurt', 'blueberry', '5~6알', false, 2),
  ('pork-cabbage-rice', 'rice', '진밥 80g', false, 1),
  ('pork-cabbage-rice', 'pork', '20g', false, 2),
  ('pork-cabbage-rice', 'cabbage', '15g', false, 3),
  ('pork-cabbage-rice', 'onion', '10g', true, 4),
  ('chicken-paprika-rice', 'rice', '진밥 80g', false, 1),
  ('chicken-paprika-rice', 'chicken', '20g', false, 2),
  ('chicken-paprika-rice', 'paprika', '15g', false, 3),
  ('chicken-paprika-rice', 'onion', '10g', true, 4),
  ('tomato-egg-rice', 'rice', '진밥 80g', false, 1),
  ('tomato-egg-rice', 'tomato', '1/4개', false, 2),
  ('tomato-egg-rice', 'egg', '1/2개', false, 3),
  ('beef-seaweed-rice', 'rice', '진밥 80g', false, 1),
  ('beef-seaweed-rice', 'beef', '20g', false, 2),
  ('beef-seaweed-rice', 'seaweed', '불린 미역 5g', false, 3),
  ('quinoa-veggie-rice', 'rice', '불린 쌀 30g', false, 1),
  ('quinoa-veggie-rice', 'quinoa', '10g', false, 2),
  ('quinoa-veggie-rice', 'carrot', '10g', false, 3),
  ('quinoa-veggie-rice', 'zucchini', '10g', false, 4),
  ('corn-potato-soup', 'corn', '30g', false, 1),
  ('corn-potato-soup', 'potato', '30g', false, 2),
  ('corn-potato-soup', 'cheese', '1/2장', true, 3),
  ('tofu-beef-patty', 'tofu', '50g', false, 1),
  ('tofu-beef-patty', 'beef', '30g', false, 2),
  ('tofu-beef-patty', 'carrot', '10g', true, 3),
  ('tofu-beef-patty', 'onion', '10g', true, 4),
  ('baby-beef-noodle', 'wheat-noodle', '삶은 국수 50g', false, 1),
  ('baby-beef-noodle', 'beef', '15g', false, 2),
  ('baby-beef-noodle', 'zucchini', '15g', false, 3),
  ('black-bean-rice', 'rice', '진밥 80g', false, 1),
  ('black-bean-rice', 'black-bean', '불린 콩 10g', false, 2),
  ('black-bean-rice', 'pumpkin', '20g', false, 3)
) as v(recipe_slug, food_slug, amount, is_optional, sort_order)
join public.recipes r on r.slug = v.recipe_slug
join public.foods f on f.slug = v.food_slug
on conflict (recipe_id, food_id) do update set
  amount = excluded.amount, is_optional = excluded.is_optional, sort_order = excluded.sort_order;

-- 새 재료·레시피도 "편집팀(검토 전)" 출처에 연결
insert into public.content_source_relations (source_id, content_type, content_id)
select '00000000-0000-4000-8000-000000000005'::uuid, c.content_type, c.id
from (
  select 'food' as content_type, id from public.foods
  union all select 'recipe', id from public.recipes
) as c(content_type, id)
on conflict (source_id, content_type, content_id) do nothing;
