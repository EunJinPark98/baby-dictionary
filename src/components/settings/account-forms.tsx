"use client";

import { Field, FormMessage, TextInput } from "@/components/ui/form";
import { SubmitButton } from "@/components/ui/submit-button";
import { useActionForm } from "@/components/ui/use-action-form";
import { deleteAccount } from "@/lib/actions/account";
import { DELETE_CONFIRM_PHRASE } from "@/lib/validation/account";

export function DeleteAccountForm() {
  const { state, pending, formRef, onSubmit, errors } = useActionForm(deleteAccount);
  return (
    <form ref={formRef} onSubmit={onSubmit} className="space-y-4" noValidate>
      <Field label={`확인을 위해 '${DELETE_CONFIRM_PHRASE}'를 입력해 주세요`} htmlFor="confirm" error={errors.confirm}>
        <TextInput id="confirm" name="confirm" autoComplete="off" placeholder={DELETE_CONFIRM_PHRASE} aria-invalid={Boolean(errors.confirm)} />
      </Field>
      <FormMessage state={state?.fieldErrors ? null : state} />
      <SubmitButton pending={pending} variant="danger" size="lg" className="w-full" pendingText="삭제하는 중…">
        모든 기록 삭제하기
      </SubmitButton>
    </form>
  );
}
