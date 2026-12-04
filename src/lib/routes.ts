/**
 * 경로 규칙 (proxy, robots, 레이아웃에서 공유)
 */

/** 개인 페이지. 검색엔진 노출 금지. (/onboarding 외에는 세션이 있어야 들어갈 수 있다) */
export const PRIVATE_PATH_PREFIXES = [
  "/today",
  "/map",
  "/week",
  "/development",
  "/baby",
  "/onboarding",
  "/settings",
  "/food/tried",
  "/admin",
] as const;

/**
 * 세션 없이 들어올 수 있는 개인 페이지 = 시작 화면.
 * 생년월일을 입력하면 게스트(Supabase 익명 로그인) 세션이 만들어진다.
 */
export const GUEST_START_PATH = "/onboarding";

/** 세션이 없을 때 시작 화면으로 보내지 않고 그대로 두는 페이지 (관리자 페이지는 권한이 없으면 404) */
export const NO_REDIRECT_PREFIXES = ["/admin"] as const;

export function matchesPrefix(pathname: string, prefixes: readonly string[]): boolean {
  return prefixes.some((prefix) => pathname === prefix || pathname.startsWith(`${prefix}/`));
}

export function isPrivatePath(pathname: string): boolean {
  return matchesPrefix(pathname, PRIVATE_PATH_PREFIXES);
}

/**
 * 세션이 없을 때 보낼 곳. null 이면 그대로 둔다.
 * 로그인 화면은 없다: 개인 페이지는 생년월일 입력(게스트 시작) 화면으로 보낸다.
 */
export function signedOutRedirect(pathname: string): string | null {
  if (!isPrivatePath(pathname) || matchesPrefix(pathname, [GUEST_START_PATH, ...NO_REDIRECT_PREFIXES])) return null;
  return GUEST_START_PATH;
}
