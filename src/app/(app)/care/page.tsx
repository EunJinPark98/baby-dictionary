import Link from "next/link";
import { CareGuideCard } from "@/components/care/care-guide-card";
import { buttonClass } from "@/components/ui/button";
import { MonthTabs, parseMonthParam } from "@/components/ui/month-tabs";
import { Disclaimer } from "@/components/ui/notice";
import { PageHeader, SectionTitle } from "@/components/ui/page-header";
import { SourceFooter } from "@/components/ui/source-footer";
import { EmptyState } from "@/components/ui/states";
import { groupInOrder, selectForMonth } from "@/lib/content/select";
import { guideSlug } from "@/lib/guide";
import { CARE_CATEGORIES, CARE_CATEGORY_ORDER, isCareCategory } from "@/lib/labels";
import { getOptionalBabyContext } from "@/lib/queries/baby";
import { getCareGuides, getSourcesFor } from "@/lib/queries/content";
import { pageMetadata } from "@/lib/seo";

export const metadata = pageMetadata({
  title: "월령별 생활 백과 · 수유 · 수면 · 건강 · 돌봄",
  description:
    "0~12개월 아기의 수유 리듬, 안전한 잠자리, 열·변·기저귀 발진 등 건강 신호, 목욕·손톱·양치까지 월령별로 정리했어요.",
  path: "/care",
});

export default async function CarePage({ searchParams }: PageProps<"/care">) {
  const [params, context, guides] = await Promise.all([searchParams, getOptionalBabyContext(), getCareGuides()]);
  const currentMonth = context ? Math.min(context.age.months, 12) : null;
  const month = parseMonthParam(params.m, currentMonth ?? 0);
  const categoryParam = typeof params.c === "string" ? params.c : "";
  const category = isCareCategory(categoryParam) ? categoryParam : null;

  const monthGuides = selectForMonth(guides, month);
  const groups = groupInOrder(monthGuides, (g) => g.category, category ? [category] : CARE_CATEGORY_ORDER);
  const shown = groups.flatMap((g) => g.items);
  const sources = await getSourcesFor(
    "care_guide",
    shown.map((g) => g.id),
  );
  const query = (c: string | null) => `/care?m=${month}${c ? `&c=${c}` : ""}`;

  return (
    <div>
      <PageHeader
        eyebrow={context ? `${context.baby.name} · ${context.age.months}개월` : "생활 백과"}
        title={`${month}개월 생활 백과`}
        description="수유, 수면, 건강, 돌봄까지 매일 궁금한 것들을 월령별로 모았어요."
      />
      <MonthTabs basePath="/care" selected={month} current={currentMonth} />

      <nav aria-label="생활 백과 분류" className="-mx-4 mb-5 overflow-x-auto px-4">
        <ul className="flex gap-2">
          <li>
            <Chip href={query(null)} active={category === null} label="전체" />
          </li>
          {CARE_CATEGORY_ORDER.map((key) => (
            <li key={key}>
              <Chip href={query(key)} active={category === key} label={`${CARE_CATEGORIES[key].emoji} ${CARE_CATEGORIES[key].label}`} />
            </li>
          ))}
        </ul>
      </nav>

      {guides.length === 0 ? (
        <EmptyState emoji="📖" title="생활 백과를 준비하고 있어요" description="곧 수유·수면·건강·돌봄 정보를 만나볼 수 있어요." />
      ) : groups.length === 0 ? (
        <EmptyState emoji="🌙" title={`${month}개월에 해당하는 정보가 아직 없어요`} description="다른 월령이나 분류를 골라 보세요." />
      ) : (
        groups.map((group) => (
          <section key={group.key} aria-labelledby={`care-${group.key}`} className="mb-2">
            <SectionTitle id={`care-${group.key}`}>
              {CARE_CATEGORIES[group.key].emoji} {CARE_CATEGORIES[group.key].label}
              <span className="ml-2 text-sm font-medium text-ink-faint">{CARE_CATEGORIES[group.key].description}</span>
            </SectionTitle>
            <ul className="space-y-3">
              {group.items.map((guide) => (
                <li key={guide.id}>
                  <CareGuideCard guide={guide} />
                </li>
              ))}
            </ul>
          </section>
        ))
      )}

      <div className="mt-6 flex flex-wrap gap-2">
        <Link href={`/guide/${guideSlug(month)}`} className={buttonClass("primary", "sm")}>
          ✦ {month}개월 전체 가이드
        </Link>
        <Link href="/safety" className={buttonClass("secondary", "sm")}>
          ⚠️ 안전 체크
        </Link>
      </div>

      <Disclaimer className="mt-6">
        이 정보는 일반적인 육아 안내이며 진료를 대신하지 않아요. 아기 상태가 걱정되면 소아청소년과에 상담하고, 응급 상황이 의심되면 즉시 119에
        연락하세요.
      </Disclaimer>
      <SourceFooter sources={sources} reviewedDates={shown.map((g) => g.reviewed_at)} hasSample={shown.some((g) => g.is_sample)} />
    </div>
  );
}

function Chip({ href, active, label }: { href: string; active: boolean; label: string }) {
  return (
    <Link
      href={href}
      scroll={false}
      aria-current={active ? "page" : undefined}
      className={`inline-flex min-h-11 items-center whitespace-nowrap rounded-full border px-4 text-sm font-semibold ${active ? "border-gold-400 bg-gold-100 text-gold-700" : "border-line bg-surface text-ink-soft"}`}
    >
      {label}
    </Link>
  );
}
