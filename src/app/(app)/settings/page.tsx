import Link from "next/link";
import type { ReactNode } from "react";
import { ThemeSelector } from "@/components/settings/theme-selector";
import { Card } from "@/components/ui/card";
import { PageHeader, SectionTitle } from "@/components/ui/page-header";
import { getIsAdmin, requireUser } from "@/lib/queries/baby";
import { privateMetadata } from "@/lib/seo";

export const metadata = privateMetadata("설정");

function SettingsRow({ href, label, description, danger = false }: { href: string; label: string; description?: string; danger?: boolean }) {
  return (
    <Link href={href} className="flex min-h-14 items-center justify-between gap-3 px-4 py-3 transition-colors hover:bg-gold-50">
      <span className="min-w-0">
        <span className={`block font-semibold ${danger ? "text-blush-500" : "text-ink"}`}>{label}</span>
        {description ? <span className="block text-[13px] text-ink-faint">{description}</span> : null}
      </span>
      <span aria-hidden className="text-ink-faint">
        ›
      </span>
    </Link>
  );
}

function Group({ children }: { children: ReactNode }) {
  return <div className="card-night divide-y divide-line overflow-hidden rounded-[var(--radius-card)] border shadow-[var(--shadow-soft)]">{children}</div>;
}

export default async function SettingsPage() {
  const user = await requireUser();
  const isAdmin = await getIsAdmin();

  return (
    <div>
      <PageHeader back={{ href: "/baby", label: "우리아기" }} title="설정" />

      <SectionTitle>화면</SectionTitle>
      <Card>
        <p className="mb-3 text-sm text-ink-soft">밝은 화면이 기본이에요. 밤중 수유 때는 다크 모드를 써 보세요.</p>
        <ThemeSelector />
      </Card>

      <SectionTitle>내 기록</SectionTitle>
      <Group>
        <div className="px-4 py-3">
          <p className="font-semibold text-ink">가입 없이 이용하고 있어요</p>
          <p className="mt-1 text-[13px] leading-relaxed text-ink-faint">
            기록은 지금 쓰는 브라우저에 연결돼 있어요. 브라우저 데이터를 지우거나 다른 기기·브라우저에서 열면 기록을 볼 수 없어요.
          </p>
        </div>
        <SettingsRow href="/baby/edit" label="아기 정보 수정" />
        {isAdmin ? <SettingsRow href="/admin" label="관리자 페이지" description="콘텐츠 관리" /> : null}
        <SettingsRow href="/settings/delete-account" label="모든 기록 삭제" description="아기 정보와 모든 기록을 지우고 처음으로 돌아가요" danger />
      </Group>

      <SectionTitle>안내</SectionTitle>
      <Group>
        <SettingsRow href="/terms" label="이용약관" />
        <SettingsRow href="/privacy" label="개인정보처리방침" />
      </Group>

      <details className="mt-8 text-[12px] text-ink-faint">
        <summary className="min-h-11 cursor-pointer content-center">관리자 지정용 ID</summary>
        <p className="mt-1 leading-relaxed">
          이 브라우저를 관리자로 지정하려면 Supabase SQL Editor 에서 아래 ID 의 role 을 admin 으로 바꾸세요.
        </p>
        <code className="mt-2 block select-all break-all rounded-xl border border-line bg-surface px-3 py-2 text-ink-soft">{user.id}</code>
      </details>
    </div>
  );
}
