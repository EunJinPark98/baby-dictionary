"use client";

import Link from "next/link";
import { usePathname, useRouter } from "next/navigation";
import { useEffect, type MouseEvent } from "react";

/**
 * 이 탭에서 앱 안 이동이 몇 번 있었는지 (클라이언트 내비게이션 동안 유지).
 * 1 이하면 바로 들어온 것(공유 링크·새로고침)이라 브라우저 뒤로가기 대신 상위 화면으로 보낸다.
 */
let visitedPages = 0;

/** 루트 레이아웃에 한 번 둔다. 경로가 바뀔 때마다 방문 수를 센다. */
export function NavigationTracker() {
  const pathname = usePathname();
  useEffect(() => {
    visitedPages += 1;
  }, [pathname]);
  return null;
}

/**
 * 화면 왼쪽 위에 항상 고정되는 뒤로가기(화살표만).
 * 앱 안에서 넘어왔으면 브라우저 기록으로 되돌아가고, 아니면 fallbackHref 로 이동한다.
 */
export function BackButton({ fallbackHref, label = "뒤로" }: { fallbackHref: string; label?: string }) {
  const router = useRouter();

  function onClick(event: MouseEvent<HTMLAnchorElement>) {
    if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    if (visitedPages > 1) {
      event.preventDefault();
      router.back();
    }
  }

  return (
    <Link
      href={fallbackHref}
      onClick={onClick}
      aria-label={label}
      title={label}
      className="fixed left-[max(0.75rem,calc(50%-23.5rem))] top-[4.25rem] z-40 flex size-11 items-center justify-center rounded-full border border-line bg-surface/85 text-ink shadow-[var(--shadow-soft)] backdrop-blur-md transition-colors hover:border-gold-500/40 hover:text-gold-700"
    >
      <svg viewBox="0 0 24 24" className="size-[22px]" fill="none" stroke="currentColor" strokeWidth={2} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
        <path d="M15 5l-7 7 7 7" />
      </svg>
    </Link>
  );
}
