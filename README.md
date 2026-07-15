# 네이밍 공모전 실시간 투표 — 배포 가이드

파일 3개: `index.html`(투표 페이지) · `schema.sql`(DB 구조) · `README.md`(이 문서)

투표 방식: 카테고리별 1개씩 선택 / 중복 방지: 이름 입력(이름당 카테고리별 1표)

---

## STEP 1 — Supabase (DB + 실시간)

1. [supabase.com](https://supabase.com) 로그인 → **New project** 생성 (Region은 Northeast Asia(Seoul) 권장)
2. 좌측 **SQL Editor** → `schema.sql` 내용 전체 붙여넣기 → **RUN**
3. 좌측 **Project Settings → API** 에서 두 값 복사
   - **Project URL** (`https://xxxx.supabase.co`)
   - **anon public** key
4. `index.html` 상단 두 줄에 붙여넣기:
   ```js
   const SUPABASE_URL  = "https://xxxx.supabase.co";
   const SUPABASE_ANON_KEY = "eyJ...";
   ```
   > anon key는 공개용이라 노출돼도 안전합니다(RLS로 INSERT/SELECT만 허용).

## STEP 2 — GitHub (코드 저장)

1. github.com → **New repository** (예: `mandu-vote`), Public
2. `index.html` 업로드 (웹에서 **Add file → Upload files** 로 드래그해도 됨)
   - `schema.sql`, `README.md`는 올려도 되고 안 올려도 됩니다(배포와 무관)

## STEP 3 — Vercel (공개 링크)

1. [vercel.com](https://vercel.com) → GitHub 계정으로 로그인
2. **Add New → Project** → 방금 만든 repo **Import**
3. 설정 그대로 **Deploy** (정적 HTML이라 빌드 설정 불필요)
4. 발급된 `https://mandu-vote.vercel.app` 링크를 사내 공유 → 끝

---

## 동작 요약
- 투표 시 3개 카테고리 선택값이 `votes` 테이블에 저장
- 화면의 막대그래프/득표수는 Supabase Realtime으로 **자동 실시간 갱신**
- 같은 이름으로 재투표하면 "이미 투표하셨습니다" 안내

## 수정하고 싶을 때
- 항목 추가/삭제: `index.html` 의 `CATEGORIES` 배열 수정
- 결과만 크게 보는 현황판이 필요하면 말씀 주세요 — 별도 `results.html` 만들어 드립니다.
