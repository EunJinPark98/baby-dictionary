import { Clause, ExternalLink, LegalPage, List, Section } from "@/components/legal/legal";
import { KAKAO_CHANNEL_URL, OPERATOR_NAME, SERVICE_NAME } from "@/lib/legal";
import { pageMetadata } from "@/lib/seo";

export const metadata = pageMetadata({
  title: "이용약관",
  description: `${SERVICE_NAME} 이용 조건과 운영자 · 이용자의 권리와 책임을 안내합니다.`,
  path: "/terms",
});

export default function TermsPage() {
  return (
    <LegalPage title="이용약관">
      <Section n={1} title="목적">
        <p>
          이 약관은 {OPERATOR_NAME}(이하 &ldquo;운영자&rdquo;)가 제공하는 {SERVICE_NAME}(이하 &ldquo;서비스&rdquo;)의 이용 조건과 운영자 · 이용자의 권리와 책임을
          정합니다.
        </p>
      </Section>

      <Section n={2} title="서비스의 내용">
        <Clause n={1}>
          서비스는 아기의 생년월일을 바탕으로 월령에 맞는 발달 · 수유 · 수면 · 이유식 · 놀이 · 건강 · 예방접종 · 안전 정보를 보여 주고, 이용자가 성장 기록을 남길 수
          있게 합니다.
        </Clause>
        <Clause n={2}>서비스는 무료이며, 회원가입이나 로그인 없이 이용할 수 있습니다.</Clause>
      </Section>

      <Section n={3} title="의료 정보에 관한 안내">
        <Clause n={1}>
          서비스의 정보는 일반적인 육아 참고 자료이며, 의사의 진료 · 진단 · 처방이나 발달 선별검사를 대신하지 않습니다. 아기마다 발달 속도와 시기에는 차이가
          있습니다.
        </Clause>
        <Clause n={2}>
          예방접종 일정 등은 바뀔 수 있으므로 질병관리청 등 공식 안내를 함께 확인해야 합니다. 아기 상태가 걱정되면 소아청소년과 등 전문가와 상담하고, 응급
          상황이 의심되면 즉시 119에 연락하세요.
        </Clause>
        <Clause n={3}>&lsquo;샘플 콘텐츠 · 검토 전&rsquo;으로 표시된 정보는 전문가 검토를 마치지 않은 내용입니다.</Clause>
      </Section>

      <Section n={4} title="기록의 보관">
        <Clause n={1}>
          기록은 로그인 계정이 아니라 이용자가 쓰는 브라우저에 연결됩니다. 브라우저 데이터를 지우거나 다른 기기 · 브라우저에서 접속하면 기존 기록을 볼 수 없으며,
          운영자는 이를 복구해 드릴 수 없습니다.
        </Clause>
        <Clause n={2}>이용자는 언제든지 [설정 → 모든 기록 삭제]로 자신의 기록을 모두 지울 수 있습니다.</Clause>
      </Section>

      <Section n={5} title="이용자의 의무">
        <List
          items={[
            "다른 사람의 정보나 사진을 그 사람의 동의 없이 올리지 않습니다.",
            "서비스의 정상적인 운영을 방해하거나, 보안 장치를 우회하려 하지 않습니다.",
            "법령이나 공공질서에 어긋나는 내용을 올리지 않습니다.",
          ]}
        />
      </Section>

      <Section n={6} title="서비스의 변경과 중단">
        <p>
          운영자는 더 나은 서비스를 위해 내용을 바꾸거나, 점검 · 장애 등 부득이한 사유가 있으면 서비스를 일시 중단할 수 있습니다. 서비스를 종료할 때는 미리 화면에
          알립니다.
        </p>
      </Section>

      <Section n={7} title="책임의 제한">
        <p>
          운영자는 무료로 제공되는 서비스의 정보를 이용해 생긴 결과에 대해 운영자의 고의나 중대한 과실이 없는 한 책임을 지지 않습니다. 이용자의 브라우저 데이터
          삭제 등으로 기록에 접근할 수 없게 된 경우도 같습니다.
        </p>
      </Section>

      <Section n={8} title="문의">
        <p>
          서비스 이용 중 궁금한 점은 <ExternalLink href={KAKAO_CHANNEL_URL}>카카오톡 채널</ExternalLink>로 문의해 주세요. 개인정보 처리에 관한 내용은
          개인정보처리방침을 따릅니다.
        </p>
      </Section>

      <Section n={9} title="약관의 변경">
        <p>약관을 바꿀 때는 시행일과 함께 서비스 화면에 알립니다.</p>
      </Section>
    </LegalPage>
  );
}
