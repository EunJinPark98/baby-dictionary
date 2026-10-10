import "server-only";

import { createClient as createSupabaseClient, type SupabaseClient } from "@supabase/supabase-js";
import { getSupabasePublicEnv } from "@/lib/env";
import type { Database } from "./database.types";

let client: SupabaseClient<Database> | null = null;

/** 공용 콘텐츠 캐시 태그. 관리자가 콘텐츠를 고치면 이 태그를 비운다 (lib/actions/admin.ts). */
export const CONTENT_CACHE_TAG = "content";
const CONTENT_CACHE_SECONDS = 60 * 60;

/**
 * 공용 콘텐츠 요청을 Next 데이터 캐시에 1시간 보관한다.
 * 개인 페이지(오늘 화면 등)가 열릴 때마다 콘텐츠 테이블 여러 개를 다시 불러오지 않아 화면이 빨라진다.
 * 이 클라이언트는 세션/쿠키가 없으므로 개인 데이터가 캐시에 섞이지 않는다.
 */
const cachedFetch: typeof fetch = (input, init) =>
  fetch(input, { ...init, next: { revalidate: CONTENT_CACHE_SECONDS, tags: [CONTENT_CACHE_TAG] } });

/**
 * 공용 콘텐츠 읽기 전용 클라이언트 (쿠키/세션 없음 → 정적 생성·ISR 가능).
 * 환경변수가 없으면 null 을 반환해 빌드가 실패하지 않도록 한다.
 */
export function getPublicClient(): SupabaseClient<Database> | null {
  const env = getSupabasePublicEnv();
  if (!env) return null;
  if (!client) {
    client = createSupabaseClient<Database>(env.url, env.anonKey, {
      auth: { persistSession: false, autoRefreshToken: false, detectSessionInUrl: false },
      global: { fetch: cachedFetch },
    });
  }
  return client;
}
