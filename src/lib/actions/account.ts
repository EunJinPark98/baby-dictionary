"use server";

import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { PHOTO_BUCKET, SELECTED_BABY_COOKIE, requireUser } from "@/lib/queries/baby";
import { createClient } from "@/lib/supabase/server";
import { DELETE_CONFIRM_PHRASE } from "@/lib/validation/account";
import { actionError, formString, type ActionState } from "./types";

/**
 * 모든 기록 삭제: 사진 파일 삭제 → 사용자 삭제(DB 함수, 모든 기록 cascade) → 이 기기의 세션 정리.
 * 모든 작업은 사용자 세션으로 실행되며 본인 데이터만 지울 수 있다.
 */
export async function deleteAccount(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const user = await requireUser();
  if (formString(formData, "confirm") !== DELETE_CONFIRM_PHRASE) {
    return actionError(`확인을 위해 '${DELETE_CONFIRM_PHRASE}'를 정확히 입력해 주세요.`, { confirm: "문구가 일치하지 않아요." });
  }

  const supabase = await createClient();

  // 1) 비공개 버킷의 본인 사진 삭제 ({userId}/profile, {userId}/milestones)
  for (const folder of ["profile", "milestones"]) {
    const prefix = `${user.id}/${folder}`;
    const { data: files } = await supabase.storage.from(PHOTO_BUCKET).list(prefix, { limit: 1000 });
    const paths = (files ?? []).filter((f) => f.name).map((f) => `${prefix}/${f.name}`);
    if (paths.length > 0) await supabase.storage.from(PHOTO_BUCKET).remove(paths);
  }

  // 2) 사용자 삭제 (profiles, babies → 모든 기록, favorites 가 함께 삭제됨)
  const { error } = await supabase.rpc("delete_my_account");
  if (error) return actionError("기록을 삭제하지 못했어요. 잠시 후 다시 시도해 주세요.");

  // 3) 이 기기의 세션/선택 정보 정리
  await supabase.auth.signOut({ scope: "local" });
  (await cookies()).delete(SELECTED_BABY_COOKIE);
  redirect("/goodbye");
}
