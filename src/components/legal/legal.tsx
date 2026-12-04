import type { ReactNode } from "react";
import { PageHeader } from "@/components/ui/page-header";
import { EFFECTIVE_DATE } from "@/lib/legal";

/** 이용약관 · 개인정보처리방침 공통 껍데기 */
export function LegalPage({ title, children }: { title: string; children: ReactNode }) {
  return (
    <article>
      <PageHeader title={title} description={`시행일 ${EFFECTIVE_DATE}`} />
      <div className="card-night rounded-[var(--radius-card)] border p-5 shadow-[var(--shadow-soft)] md:p-7">{children}</div>
    </article>
  );
}

/** 번호가 붙는 큰 항목 */
export function Section({ n, title, children }: { n: number; title: string; children: ReactNode }) {
  return (
    <section className="mt-9 first:mt-0">
      <h2 className="text-base font-bold text-ink">
        제{n}조 ({title})
      </h2>
      <div className="mt-2.5 space-y-2.5 text-sm leading-7 text-ink-soft">{children}</div>
    </section>
  );
}

const MARKS = ["①", "②", "③", "④", "⑤", "⑥", "⑦", "⑧", "⑨", "⑩"];

/** 조 안에서 ①②③ 로 나뉘는 항 */
export function Clause({ n, children }: { n: number; children: ReactNode }) {
  return (
    <p className="flex gap-2">
      <span className="shrink-0 text-ink-faint">{MARKS[n - 1] ?? `${n}.`}</span>
      <span className="min-w-0">{children}</span>
    </p>
  );
}

/** 가운뎃점 목록 */
export function List({ items }: { items: ReactNode[] }) {
  return (
    <ul className="ml-1 space-y-1.5">
      {items.map((item, i) => (
        <li key={i} className="flex gap-2">
          <span aria-hidden className="shrink-0 text-gold-500">
            ·
          </span>
          <span className="min-w-0">{item}</span>
        </li>
      ))}
    </ul>
  );
}

/** 항목 묶음: 폰에서도 잘리지 않도록 한 줄을 카드 하나로 */
export function Table({ head, rows }: { head: string[]; rows: ReactNode[][] }) {
  return (
    <div className="space-y-2.5">
      {rows.map((row, i) => (
        <div key={i} className="rounded-xl border border-line bg-surface/60 px-4 py-3">
          {row.map((cell, j) => (
            <div key={j} className="flex gap-3 py-1">
              <span className="w-[72px] shrink-0 text-xs leading-6 text-ink-faint">{head[j]}</span>
              <span className="min-w-0 flex-1 text-[13px] leading-6 text-ink">{cell}</span>
            </div>
          ))}
        </div>
      ))}
    </div>
  );
}

export function ExternalLink({ href, children }: { href: string; children: ReactNode }) {
  return (
    <a href={href} target="_blank" rel="noopener noreferrer" className="font-medium text-gold-700 underline underline-offset-2">
      {children}
    </a>
  );
}
