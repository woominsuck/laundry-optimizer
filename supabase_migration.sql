-- 피드백 1: 옷장을 계정(user_id)별로 저장하기
-- Supabase 대시보드 > SQL Editor 에 붙여넣고 Run

alter table public.clothes
  add column if not exists user_id uuid references auth.users(id) on delete cascade;

alter table public.clothes enable row level security;

-- 예전에 만든 "누구나 읽기/쓰기" 정책이 남아 있으면 계정 구분이 무력화되므로
-- Authentication > Policies 에서 clothes 테이블의 기존 정책을 먼저 삭제하세요.

create policy "own clothes select" on public.clothes
  for select to authenticated using (auth.uid() = user_id);
create policy "own clothes insert" on public.clothes
  for insert to authenticated with check (auth.uid() = user_id);
create policy "own clothes update" on public.clothes
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own clothes delete" on public.clothes
  for delete to authenticated using (auth.uid() = user_id);

-- (선택) 이메일 확인 메일 없이 바로 가입시키려면
-- Authentication > Providers > Email 에서 "Confirm email" 을 끄세요.
