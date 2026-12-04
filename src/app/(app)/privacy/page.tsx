import { Clause, ExternalLink, LegalPage, List, Section, Table } from "@/components/legal/legal";
import { CONTACT_EMAIL, INSTAGRAM_URL, KAKAO_CHANNEL_URL, OPERATOR_NAME, SERVICE_NAME } from "@/lib/legal";
import { pageMetadata } from "@/lib/seo";

export const metadata = pageMetadata({
  title: "개인정보처리방침",
  description: `${SERVICE_NAME}이 어떤 정보를 받아 어떻게 쓰고 언제 지우는지 안내합니다.`,
  path: "/privacy",
});

export default function PrivacyPage() {
  return (
    <LegalPage title="개인정보처리방침">
      <p className="text-sm leading-7 text-ink-soft">
        {OPERATOR_NAME}(이하 &ldquo;운영자&rdquo;)는 {SERVICE_NAME}(이하 &ldquo;서비스&rdquo;)를 제공하면서 이용자의 개인정보를 소중히 다루며,
        「개인정보 보호법」 등 관계 법령을 지킵니다. 이 방침은 서비스가 어떤 정보를 받아 무엇에 쓰고 언제 지우는지를 알려 드리기 위한 것입니다.
      </p>

      <div className="mt-9">
        <Section n={1} title="수집하는 개인정보 항목과 수집 방법">
          <Clause n={1}>
            서비스는 회원가입이나 로그인 없이 이용할 수 있으며, 이름 · 이메일 · 전화번호 같은 이용자(보호자)의 연락처를 받지 않습니다.
          </Clause>
          <Table
            head={["구분", "항목", "수집 방법"]}
            rows={[
              ["아기 정보", "아기 이름(별명 가능), 생년월일, 성별(선택), 사진(선택)", "이용자가 직접 입력 · 업로드"],
              [
                "성장 기록",
                "키 · 몸무게 · 머리둘레, 발달 · 이유식 · 예방접종 기록, 성장 순간 메모와 사진, 저장한 콘텐츠",
                "이용자가 직접 입력 · 업로드 (모두 선택)",
              ],
              ["자동 생성 정보", "기록을 이 브라우저에 연결하기 위한 익명 세션 쿠키, 선택한 아기 · 화면 테마 설정", "서비스 이용 과정에서 자동 생성"],
            ]}
          />
          <Clause n={2}>서비스는 주민등록번호 등 고유식별정보를 수집하지 않습니다.</Clause>
          <Clause n={3}>
            아기에 관한 정보는 법정대리인인 보호자가 직접 입력하는 것입니다. 성장 · 예방접종 기록처럼 건강과 관련된 내용은 이용자가 원할 때만 입력하며,
            입력하지 않아도 서비스를 이용할 수 있습니다.
          </Clause>
        </Section>

        <Section n={2} title="개인정보의 이용 목적">
          <List
            items={[
              "생년월일로 월령 · 주수를 계산해 시기에 맞는 정보를 보여 주는 것",
              "이용자가 남긴 기록의 저장 · 조회 · 수정 · 삭제",
              "문의에 대한 답변",
            ]}
          />
          <p>서비스는 위 목적을 벗어나 개인정보를 이용하지 않으며, 광고 전송이나 이용자 분석을 위한 별도의 추적 도구를 두고 있지 않습니다.</p>
        </Section>

        <Section n={3} title="보유 기간과 파기">
          <Clause n={1}>
            기록은 이용자가 [설정 → 모든 기록 삭제]를 하면 사진을 포함해 즉시 영구 삭제되며, 그 전까지 보관됩니다.
          </Clause>
          <Clause n={2}>
            기록은 로그인 계정이 아니라 브라우저의 세션에 연결됩니다. 브라우저 데이터를 지우거나 다른 기기에서 접속하면 기존 기록에 다시 접근할 수 없고, 운영자도
            이용자를 확인할 방법이 없습니다. 이렇게 접근할 수 없게 된 기록은 운영자가 정리할 수 있습니다.
          </Clause>
        </Section>

        <Section n={4} title="개인정보의 제3자 제공">
          <p>서비스는 이용자의 개인정보를 제3자에게 제공하지 않습니다. 다만 법령에 따라 요구되는 경우는 예외로 합니다.</p>
        </Section>

        <Section n={5} title="개인정보 처리의 위탁">
          <p>서비스 운영을 위해 아래 업체의 클라우드 서비스를 이용하며, 정보는 이 업체들의 서버에 저장 · 처리됩니다.</p>
          <Table
            head={["업체", "위탁 업무"]}
            rows={[
              ["Supabase Inc.", "데이터베이스 · 사진 파일 저장, 익명 세션 관리"],
              ["Vercel Inc.", "웹사이트 호스팅 · 전송"],
            ]}
          />
        </Section>

        <Section n={6} title="이용자의 권리">
          <List
            items={[
              "언제든지 [우리아기 → 아기 정보 수정]에서 정보를 고치거나 기록을 개별 삭제할 수 있습니다.",
              "[설정 → 모든 기록 삭제]로 모든 정보를 한 번에 삭제할 수 있습니다.",
              "그 밖의 열람 · 정정 · 삭제 · 처리정지 요청은 아래 문의처로 하실 수 있습니다.",
            ]}
          />
        </Section>

        <Section n={7} title="쿠키의 사용">
          <p>
            서비스는 기록을 이 브라우저에 연결하고 선택한 아기 · 화면 설정을 기억하기 위해서만 쿠키를 사용합니다. 브라우저 설정에서 쿠키를 거부할 수 있지만, 그러면
            기록을 저장하고 다시 볼 수 없습니다.
          </p>
        </Section>

        <Section n={8} title="안전성 확보 조치">
          <List
            items={[
              "모든 통신은 HTTPS 로 암호화됩니다.",
              "데이터베이스 행 단위 보안(RLS)으로 각 기록은 그 기록을 만든 세션만 읽고 쓸 수 있습니다.",
              "사진은 비공개 저장소에 보관되며, 화면에는 짧은 시간만 유효한 주소로만 표시됩니다.",
            ]}
          />
        </Section>

        <Section n={9} title="문의처">
          <p>개인정보와 관련된 문의는 아래로 연락해 주세요.</p>
          <List
            items={[
              <>운영자: {OPERATOR_NAME}</>,
              <>
                이메일: <ExternalLink href={`mailto:${CONTACT_EMAIL}`}>{CONTACT_EMAIL}</ExternalLink>
              </>,
              <>
                카카오톡: <ExternalLink href={KAKAO_CHANNEL_URL}>별마마파파 채널</ExternalLink>
              </>,
              <>
                인스타그램: <ExternalLink href={INSTAGRAM_URL}>@byeolmamapapa</ExternalLink>
              </>,
            ]}
          />
        </Section>

        <Section n={10} title="방침의 변경">
          <p>이 방침을 바꿀 때는 시행일과 함께 서비스 화면에 알립니다.</p>
        </Section>
      </div>
    </LegalPage>
  );
}
