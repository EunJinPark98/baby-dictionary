import Image from "next/image";
import Link from "next/link";
import { INSTAGRAM_URL, KAKAO_CHANNEL_URL, OPERATOR_NAME, OPERATOR_URL, SERVICE_NAME } from "@/lib/legal";

/** 헤더 로고: 별마마파파 마크 + 서비스명 (별별 작명소와 같은 구성) */
export function Logo({ href = "/" }: { href?: string }) {
  return (
    <Link href={href} className="inline-flex min-h-11 items-center gap-2.5 rounded-xl">
      <Image
        src="/brand/byeolmamapapa-logo.png"
        alt=""
        width={30}
        height={30}
        className="rounded-full shadow-[0_0_0_1px_rgb(245_197_66/0.25),0_0_18px_rgb(245_197_66/0.25)]"
        priority
      />
      <span className="font-brand text-[18px] font-bold tracking-[0.02em] text-ink">아기별 지도</span>
    </Link>
  );
}

/** 페이지 하단: 별마마파파 서명 · 문의 · 약관 (별빛 초대장과 같은 구성) */
export function BrandFooter() {
  return (
    <footer className="mt-14 border-t border-line px-4 py-14 text-center">
      <span className="font-brand text-lg text-ink">{SERVICE_NAME}</span>
      <div className="mx-auto mt-7 flex items-center justify-center gap-2.5" aria-hidden>
        <span className="h-px w-12 bg-gold-200" />
        <span className="text-[10px] text-gold-500">✦</span>
        <span className="h-px w-12 bg-gold-200" />
      </div>
      <a
        href={OPERATOR_URL}
        target="_blank"
        rel="noopener noreferrer"
        className="mt-6 flex items-center justify-center gap-1.5 transition hover:opacity-80"
      >
        <Image src="/brand/byeolmamapapa-logo.png" alt="" width={20} height={20} className="size-5 rounded-full shadow-sm" />
        <span className="text-sm font-medium text-gold-700">{OPERATOR_NAME}</span>
      </a>
      <p className="mt-1.5 text-xs text-ink-faint">결혼 · 육아 · 가족을 위한 웹서비스</p>

      {/* 문의하기 */}
      <div className="mt-6 flex items-center justify-center gap-3">
        <a href={INSTAGRAM_URL} target="_blank" rel="noopener noreferrer" className={pillClass}>
          <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
            <path d="M7.8 2h8.4C19.4 2 22 4.6 22 7.8v8.4c0 3.2-2.6 5.8-5.8 5.8H7.8C4.6 22 2 19.4 2 16.2V7.8C2 4.6 4.6 2 7.8 2m-.3 2C5.5 4 4 5.5 4 7.5v9c0 2 1.5 3.5 3.5 3.5h9c2 0 3.5-1.5 3.5-3.5v-9c0-2-1.5-3.5-3.5-3.5h-9m11.1 1.5c.6 0 1 .4 1 1s-.4 1-1 1-1-.4-1-1 .4-1 1-1m-5.8 1.5c3.3 0 6 2.7 6 6s-2.7 6-6 6-6-2.7-6-6 2.7-6 6-6m0 2c-2.2 0-4 1.8-4 4s1.8 4 4 4 4-1.8 4-4-1.8-4-4-4z" />
          </svg>
          Instagram
        </a>
        <a href={KAKAO_CHANNEL_URL} target="_blank" rel="noopener noreferrer" className={pillClass}>
          <svg width="14" height="14" viewBox="0 0 24 24" fill="currentColor" aria-hidden>
            <path d="M12 3C6.48 3 2 6.54 2 10.9c0 2.8 1.86 5.26 4.66 6.65l-.95 3.51c-.08.31.27.56.54.38l4.13-2.73c.53.05 1.07.08 1.62.08 5.52 0 10-3.54 10-7.9S17.52 3 12 3z" />
          </svg>
          카카오톡 문의
        </a>
      </div>

      <div className="mt-7 flex items-center justify-center gap-3 text-xs">
        <Link href="/terms" className="inline-flex min-h-9 items-center text-ink-faint transition hover:text-gold-700">
          이용약관
        </Link>
        <span className="h-2.5 w-px bg-line" aria-hidden />
        <Link href="/privacy" className="inline-flex min-h-9 items-center font-medium text-ink-soft transition hover:text-gold-700">
          개인정보처리방침
        </Link>
      </div>

      <p className="mt-5 text-[11px] text-ink-faint/70">© 2026 별마마파파. All rights reserved.</p>
    </footer>
  );
}

const pillClass =
  "flex min-h-9 items-center gap-1.5 rounded-full border border-gold-200 px-4 py-2 text-xs font-medium text-gold-700 transition hover:bg-gold-50";
