// supabase/migrations/*.sql + seed 파일 → supabase/setup_all.sql
// Supabase SQL Editor 에 한 번에 붙여넣기 위한 파일을 만든다.  실행: npm run db:bundle
//
// 이미 운영 중인 프로젝트에 새 기능을 추가할 때 실행할 파일은 UPDATES 에 정의한다.
// (마이그레이션 + 해당 seed 를 묶어 supabase/updates/*.sql 로 만든다)
import { mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";

const dir = "supabase/migrations";
const migrations = readdirSync(dir).filter((f) => f.endsWith(".sql")).sort().map((f) => `${dir}/${f}`);
const seeds = ["supabase/seed.sql", "supabase/seed_food_more.sql", "supabase/seed_care.sql"];
const files = [...migrations, ...seeds];

const join = (list) => list.map((f) => `\n-- ───────── ${f} ─────────\n${readFileSync(f, "utf8")}`).join("\n");

const header = `-- =============================================================================
-- 아기별 지도 — Supabase 전체 설정 (자동 생성 파일, 직접 수정하지 마세요)
-- 생성: npm run db:bundle  /  포함: ${files.join(", ")}
-- 사용: Supabase Dashboard → SQL Editor → New query → 이 파일 전체 붙여넣기 → Run
-- 주의: 새 프로젝트에서 한 번만 실행하세요.
-- =============================================================================
`;
writeFileSync("supabase/setup_all.sql", header + join(files));
console.log(`supabase/setup_all.sql <- ${files.length} files`);

// 운영 중인 프로젝트용 업데이트 묶음
const UPDATES = [
  {
    name: "2026-12-04_care_guides",
    description: "생활 백과(수유·수면·건강·돌봄) 테이블 + 샘플 콘텐츠",
    files: ["supabase/migrations/20261204000000_care_guides.sql", "supabase/seed_care.sql"],
  },
];
mkdirSync("supabase/updates", { recursive: true });
for (const update of UPDATES) {
  const out = `supabase/updates/${update.name}.sql`;
  const head = `-- =============================================================================
-- 아기별 지도 — 업데이트: ${update.description} (자동 생성 파일, 직접 수정하지 마세요)
-- 대상: setup_all.sql 을 이미 실행해 운영 중인 Supabase 프로젝트
-- 사용: Supabase Dashboard → SQL Editor → New query → 이 파일 전체 붙여넣기 → Run (한 번만)
-- 포함: ${update.files.join(", ")}
-- =============================================================================
`;
  writeFileSync(out, head + join(update.files));
  console.log(`${out} <- ${update.files.length} files`);
}
