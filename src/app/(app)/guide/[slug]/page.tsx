import Link from "next/link";
import { notFound } from "next/navigation";
import { CareGuideCard } from "@/components/care/care-guide-card";
import { DevelopmentItemCard } from "@/components/development/development-item-card";
import { ActivityCard } from "@/components/play/activity-card";
import { buttonClass } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Disclaimer } from "@/components/ui/notice";
import { PageHeader, SectionTitle } from "@/components/ui/page-header";
import { SourceFooter } from "@/components/ui/source-footer";
import { EmptyState } from "@/components/ui/states";
import { pickForMonth, selectForMonth, selectVaccinesForMonth } from "@/lib/content/select";
import { GUIDE_MAX_MONTH, guideMonths, guideSlug, parseGuideSlug } from "@/lib/guide";
import { CARE_CATEGORIES, DEVELOPMENT_DOMAINS, DEVELOPMENT_DOMAIN_ORDER } from "@/lib/labels";
import {
  getActivities,
  getCareGuides,
  getDevelopmentItems,
  getFeedingStages,
  getSafetyGuides,
  getSourcesForMany,
  getVaccines,
} from "@/lib/queries/content";
import type { CareCategory, CareGuideRow } from "@/lib/supabase/database.types";
import { pageMetadata } from "@/lib/seo";

export const revalidate = 3600;

export function generateStaticParams() {
  return guideMonths().map((month) => ({ slug: guideSlug(month) }));
}

export async function generateMetadata({ params }: PageProps<"/guide/[slug]">) {
  const { slug } = await params;
  const month = parseGuideSlug(slug);
  if (month === null) return {};
  return pageMetadata({
    title: `${month}개월 아기 백과 · 발달·수유·수면·이유식·건강·접종`,
    description: `생후 ${month}개월 아기의 발달, 수유와 이유식, 수면, 놀이, 건강, 돌봄, 예방접종, 안전 정보를 한 페이지에 모았어요. 아기마다 발달 속도에는 차이가 있어요.`,
    path: `/guide/${slug}`,
    type: "article",
  });
}

export default async function MonthGuidePage({ params }: PageProps<"/guide/[slug]">) {
  const { slug } = await params;
  const month = parseGuideSlug(slug);
  if (month === null) notFound();

  const [developmentItems, activities, feedingStages, safetyGuides, careGuides, vaccines] = await Promise.all([
    getDevelopmentItems(),
    getActivities(),
    getFeedingStages(),
    getSafetyGuides(),
    getCareGuides(),
    getVaccines(),
  ]);
  const development = selectForMonth(developmentItems, month);
  const activitiesNow = selectForMonth(activities, month).slice(0, 4);
  // 이유식은 첫 단계가 시작되기 전(어린 월령)에는 보여주지 않는다
  const feeding = feedingStages.some((stage) => stage.min_month <= month) ? pickForMonth(feedingStages, month) : null;
  const safety = selectForMonth(safetyGuides, month);
  const careNow = selectForMonth(careGuides, month);
  const care = (category: CareCategory) => careNow.filter((g) => g.category === category);
  const vaccinesNow = selectVaccinesForMonth(vaccines, month);
  const sources = await getSourcesForMany([
    { type: "development_item", ids: development.map((i) => i.id) },
    { type: "activity", ids: activitiesNow.map((i) => i.id) },
    { type: "feeding_stage", ids: feeding ? [feeding.id] : [] },
    { type: "safety_guide", ids: safety.map((i) => i.id) },
    { type: "care_guide", ids: careNow.map((i) => i.id) },
    { type: "vaccine", ids: vaccinesNow.map((i) => i.id) },
  ]);
  const shown = [...development, ...activitiesNow, ...(feeding ? [feeding] : []), ...safety, ...careNow, ...vaccinesNow];

  // 목차: 내용이 있는 섹션만
  const toc = [
    { id: "development", label: "🧠 발달", show: true },
    { id: "feeding", label: "🍼 수유", show: care("feeding").length > 0 },
    { id: "solids", label: "🥣 이유식", show: feeding !== null },
    { id: "sleep", label: "😴 수면", show: care("sleep").length > 0 },
    { id: "play", label: "🎈 놀이", show: activitiesNow.length > 0 },
    { id: "health", label: "🩺 건강", show: care("health").length > 0 },
    { id: "care", label: "🛁 돌봄", show: care("care").length > 0 },
    { id: "vaccines", label: "💉 예방접종", show: vaccinesNow.length > 0 },
    { id: "safety", label: "⚠️ 안전", show: safety.length > 0 },
  ].filter((item) => item.show);

  return (
    <div>
      <PageHeader
        back={{ href: "/guide", label: "월령별 백과" }}
        eyebrow="이번 달 백과"
        title={`${month}개월 아기 백과`}
        description="이 시기에 관찰될 수 있는 모습과 먹고, 자고, 놀고, 돌보는 데 필요한 정보를 한 페이지에 모았어요."
      />

      <nav aria-label="이 페이지 목차" className="-mx-4 mb-4 overflow-x-auto px-4">
        <ul className="flex gap-2">
          {toc.map((item) => (
            <li key={item.id}>
              <a
                href={`#${item.id}`}
                className="inline-flex min-h-11 items-center whitespace-nowrap rounded-full border border-line bg-surface px-4 text-sm font-semibold text-ink-soft hover:border-gold-400"
              >
                {item.label}
              </a>
            </li>
          ))}
        </ul>
      </nav>
      <Disclaimer className="mb-2" />

      <SectionTitle id="development">🧠 발달</SectionTitle>
      {development.length === 0 ? (
        <EmptyState title="이 달의 발달 정보를 준비하고 있어요" />
      ) : (
        DEVELOPMENT_DOMAIN_ORDER.map((domain) => {
          const items = development.filter((i) => i.domain === domain);
          if (items.length === 0) return null;
          return (
            <div key={domain} className="mb-4">
              <h3 className="mb-2 text-sm font-bold text-ink-soft">
                {DEVELOPMENT_DOMAINS[domain].emoji} {DEVELOPMENT_DOMAINS[domain].label}
              </h3>
              <ul className="space-y-3">
                {items.map((item) => (
                  <li key={item.id}>
                    <DevelopmentItemCard item={item} />
                  </li>
                ))}
              </ul>
            </div>
          );
        })
      )}

      <CareSection id="feeding" category="feeding" month={month} guides={care("feeding")} />

      {feeding ? (
        <>
          <SectionTitle id="solids">🥣 이유식</SectionTitle>
          <Card tone="star">
            <p className="font-bold text-ink">{feeding.title}</p>
            <p className="mt-1 text-sm leading-relaxed text-ink-soft">{feeding.summary}</p>
            <Link href="/food" className={buttonClass("secondary", "sm", "mt-3")}>
              이유식 가이드 보기
            </Link>
          </Card>
        </>
      ) : null}

      <CareSection id="sleep" category="sleep" month={month} guides={care("sleep")} />

      {activitiesNow.length > 0 ? (
        <>
          <SectionTitle id="play">🎈 추천 놀이</SectionTitle>
          <ul className="grid gap-3 sm:grid-cols-2">
            {activitiesNow.map((activity) => (
              <li key={activity.id}>
                <ActivityCard activity={activity} />
              </li>
            ))}
          </ul>
        </>
      ) : null}

      <CareSection id="health" category="health" month={month} guides={care("health")} />
      <CareSection id="care" category="care" month={month} guides={care("care")} />

      {vaccinesNow.length > 0 ? (
        <>
          <SectionTitle id="vaccines">💉 이 시기 예방접종</SectionTitle>
          <Card tone="sky">
            <ul className="space-y-2">
              {vaccinesNow.map((vaccine) => (
                <li key={vaccine.id} className="flex flex-wrap items-baseline justify-between gap-x-3 gap-y-0.5">
                  <span className="font-semibold text-ink">
                    {vaccine.name} {vaccine.dose_label}
                    <span className="ml-1.5 text-sm font-normal text-ink-soft">{vaccine.disease}</span>
                  </span>
                  <span className="text-sm text-ink-faint">{vaccine.recommended_label}</span>
                </li>
              ))}
            </ul>
            <p className="mt-3 text-[13px] leading-relaxed text-ink-faint">
              일정은 바뀔 수 있어요. 질병관리청 예방접종도우미에서 최신 일정을 확인하세요.
            </p>
            <Link href="/baby/vaccines" className={buttonClass("secondary", "sm", "mt-3")}>
              우리 아기 접종 일정
            </Link>
          </Card>
        </>
      ) : null}

      {safety.length > 0 ? (
        <>
          <SectionTitle id="safety">⚠️ 안전</SectionTitle>
          <ul className="space-y-2">
            {safety.map((guide) => (
              <li key={guide.id} className="rounded-2xl border border-line bg-surface px-4 py-3">
                <p className="font-semibold text-ink">
                  {guide.emoji} {guide.title}
                </p>
                <p className="mt-0.5 text-sm text-ink-soft">{guide.summary}</p>
              </li>
            ))}
          </ul>
        </>
      ) : null}

      <nav aria-label="다른 월령" className="mt-8 grid grid-cols-2 gap-2">
        {month > 0 ? (
          <Link href={`/guide/${guideSlug(month - 1)}`} className={buttonClass("secondary", "md")}>
            ‹ {month - 1}개월
          </Link>
        ) : (
          <span />
        )}
        {month < GUIDE_MAX_MONTH ? (
          <Link href={`/guide/${guideSlug(month + 1)}`} className={buttonClass("secondary", "md")}>
            {month + 1}개월 ›
          </Link>
        ) : null}
      </nav>

      <SourceFooter
        sources={sources}
        reviewedDates={shown.map((c) => c.reviewed_at)}
        hasSample={shown.some((c) => c.is_sample)}
      />
    </div>
  );
}

function CareSection({ id, category, month, guides }: { id: string; category: CareCategory; month: number; guides: CareGuideRow[] }) {
  if (guides.length === 0) return null;
  const label = CARE_CATEGORIES[category];
  return (
    <>
      <SectionTitle
        id={id}
        action={
          <Link href={`/care?m=${month}&c=${category}`} className="min-h-11 content-center text-sm font-semibold text-gold-700">
            더 보기 ›
          </Link>
        }
      >
        {label.emoji} {label.label}
      </SectionTitle>
      <ul className="space-y-3">
        {guides.map((guide) => (
          <li key={guide.id}>
            <CareGuideCard guide={guide} />
          </li>
        ))}
      </ul>
    </>
  );
}
