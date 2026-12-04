import { SampleBadge } from "@/components/ui/badge";
import { Card } from "@/components/ui/card";
import { CARE_CATEGORIES, formatMonthRange } from "@/lib/labels";
import type { CareGuideRow } from "@/lib/supabase/database.types";

/** 생활 백과 항목: 요약 → 이렇게 해 보세요 → 이럴 땐 진료 상담 */
export function CareGuideCard({ guide, showCategory = false }: { guide: CareGuideRow; showCategory?: boolean }) {
  const category = CARE_CATEGORIES[guide.category];
  return (
    <Card as="article">
      <div className="flex flex-wrap items-center gap-2 text-[13px] font-semibold text-gold-700">
        {showCategory && category ? (
          <span>
            {category.emoji} {category.label}
          </span>
        ) : null}
        <span className="text-ink-faint">{formatMonthRange(guide.min_month, guide.max_month)}</span>
        <SampleBadge show={guide.is_sample} />
      </div>
      <h3 className="mt-1 text-lg font-bold text-ink">
        <span aria-hidden>{guide.emoji}</span> {guide.title}
      </h3>
      {guide.summary ? <p className="mt-1 text-[15px] leading-relaxed text-ink-soft">{guide.summary}</p> : null}

      {guide.tips.length > 0 ? (
        <ul className="mt-3 space-y-1.5 text-[15px] leading-relaxed text-ink">
          {guide.tips.map((tip) => (
            <li key={tip} className="flex gap-2">
              <span aria-hidden className="text-gold-500">
                ✦
              </span>
              <span>{tip}</span>
            </li>
          ))}
        </ul>
      ) : null}

      {guide.see_doctor.length > 0 ? (
        <div className="mt-4 rounded-2xl border border-blush-500/25 bg-blush-50 p-3">
          <p className="text-sm font-bold text-blush-500">🩺 이럴 땐 진료 상담</p>
          <ul className="mt-1.5 space-y-1 text-sm leading-relaxed text-ink">
            {guide.see_doctor.map((line) => (
              <li key={line} className="flex gap-2">
                <span aria-hidden>•</span>
                <span>{line}</span>
              </li>
            ))}
          </ul>
        </div>
      ) : null}
    </Card>
  );
}
