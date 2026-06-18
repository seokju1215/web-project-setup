---
name: web-project-setup
description: >
  새 웹 프로젝트를 처음부터 세팅할 때 사용하는 스킬. 아이디어 기획부터 GitHub 레포 생성, DB 세팅(Prisma/Supabase), Vercel 배포 연결까지 자동으로 처리한다.
  "새 프로젝트 만들어줘", "프로젝트 세팅해줘", "웹 시작할거야", "next.js 프로젝트 만들어줘", "vite 세팅해줘", "레포 만들고 시작하자", "db 붙여서 프로젝트 만들어줘", "prisma 세팅해줘", "supabase 연결해줘", "새로운 거 만들어볼까", "아이디어 있는데 웹으로 만들고 싶어" 같은 말이 나오면 반드시 이 스킬을 사용한다.
  사용자가 스택을 명시하지 않아도 웹 프로젝트 시작 의도가 보이면 즉시 트리거한다.
---

# 웹 프로젝트 세팅 스킬

## 목표

아이디어가 생긴 시점에 바로 시작할 수 있도록, 기획 → 기술 결정 → 세팅의 흐름을 자동으로 처리한다:

1. 아이디어 대화 → plan/ 초안 작성
2. 기술 스택 결정
3. 프로젝트 보일러플레이트 생성
4. UI 라이브러리 + DB 세팅
5. Git 초기화 + GitHub 레포 생성 + 첫 커밋 & 푸시
6. Vercel 연결

---

## Step 1: 아이디어 파악

기술 질문을 하기 전에, 먼저 무엇을 만들려는지 파악한다.

사용자에게 짧게 물어본다:

> "어떤 거 만들려고 해? 간단하게 설명해줘."

사용자의 답변을 듣고 다음 내용을 파악한다. 모르는 게 있으면 한두 가지만 추가로 물어본다 — 너무 많이 캐묻지 않는다:

- **무엇을 만드는가** — 어떤 서비스/툴/사이트인가
- **누가 쓸 것인가** — 나만 쓸 건지, 다른 사람도 쓸 건지
- **핵심 기능이 뭔가** — 꼭 있어야 할 기능 2~3개
- **데이터를 저장해야 하는가** — DB 필요 여부 판단용

이 대화에서 얻은 맥락은 이후 plan/ 파일과 기술 결정에 모두 반영한다.

---

## Step 2: plan/ 초안 작성

아이디어 대화 내용을 바탕으로 `plan/` 폴더와 파일들을 즉시 생성한다. 나중에 채우라고 비워두지 말고, 대화에서 파악한 내용으로 최대한 채운다. 불확실한 부분은 `(미정)` 또는 추정값으로 표시한다.

```
plan/
├── overview.md
├── features.md
├── design.md
├── tech.md
└── tasks.md
```

### overview.md
```markdown
# <프로젝트명> 개요

## 한 줄 설명
> <사용자가 설명한 내용을 한 문장으로 압축>

## 배경 및 목적
- <왜 만드는가 — 대화에서 파악한 내용>
- <누가 쓸 것인가>
- <어떤 문제를 해결하는가>

## 핵심 목표
- [ ] <목표 1>
- [ ] <목표 2>

## 범위 (Scope)
**포함:**
- <핵심 기능>

**제외 (일단 MVP에서는):**
- <나중으로 미룰 것들>
```

### features.md
```markdown
# 기능 목록

## 핵심 기능 (MVP)
| 기능 | 설명 | 우선순위 |
|------|------|----------|
| <기능1> | <설명> | 높음 |

## 추가 기능 (v2+)
| 기능 | 설명 |
|------|------|
| <기능> | <설명> |
```

### design.md
```markdown
# 디자인 / UI

## 페이지 구조
- `/` — 홈
- <대화에서 파악한 주요 페이지들>

## 컴포넌트 구조
- <예상되는 주요 컴포넌트>

## 디자인 방향
- 톤앤매너: <미정 또는 사용자가 언급한 것>
- 레퍼런스: <미정>
```

### tech.md — 아직 기술 결정 전이므로 스택 칸은 비워두고 "Step 3에서 확정" 표시
```markdown
# 기술 결정

## 스택
- Framework: (Step 3에서 결정)
- Language: (Step 3에서 결정)
- Styling: (Step 3에서 결정)
- DB: <DB 필요 여부는 대화에서 파악한 것으로 표시>
- 배포: Vercel

## 폴더 구조
(스택 결정 후 업데이트)

## 주요 결정 사항
-
```

### tasks.md
```markdown
# 할 일

## 진행 중
- [ ] 기술 스택 결정 및 세팅

## 백로그
- [ ] 기본 레이아웃 구성
- [ ] <핵심 기능 1> 구현
- [ ] <핵심 기능 2> 구현
- [ ] 배포 및 도메인 연결

## 완료
- [x] 아이디어 기획
- [x] 프로젝트 초기 세팅
```

파일 생성 후 plan/ 내용을 간단히 요약해서 사용자에게 보여주고 확인받는다:

> "이렇게 정리했어. 맞아? 빠진 거 있으면 말해줘."

피드백 반영 후 Step 3으로 진행한다.

---

## Step 3: 기술 스택 결정

plan/ 대화에서 파악한 내용(DB 필요 여부 등)을 활용해 AskUserQuestion으로 기술 질문을 한다. 이미 대화에서 확인된 항목은 건너뛴다.

**1차 질문 (핵심):**
- **프로젝트 이름** — 영문 소문자 + 하이픈 (예: `my-app`)
- **스택** — Next.js App Router (추천) / Next.js Pages Router / Vite + React / 기타
- **언어** — TypeScript / JavaScript
- **프로젝트 생성 위치** — 기본값 `~/dev`

**2차 질문 (옵션):**
- **Tailwind CSS** — 포함 여부
- **shadcn/ui** — 포함 여부 (Tailwind 선택 시만)
- **DB** — 없음 / Prisma만 / Supabase만 / Prisma + Supabase (DB 필요 여부는 이미 파악했으면 선택지 좁혀서 제시)
- **GitHub 레포** — public / private

결정된 스택을 `plan/tech.md`에 반영해서 업데이트한다.

---

## Step 4: 프로젝트 생성

### 4-1. 보일러플레이트

**Next.js:**
```bash
cd <프로젝트_위치>
npx create-next-app@latest <프로젝트명> \
  --typescript \
  --tailwind \
  --eslint \
  --app \
  --no-src-dir \
  --import-alias "@/*" \
  --yes
```
(TypeScript, Tailwind, App Router 선택 여부에 따라 플래그 조정)

**Vite + React:**
```bash
cd <프로젝트_위치>
npm create vite@latest <프로젝트명> -- --template react-ts
cd <프로젝트명> && npm install
```

Vite + Tailwind 추가:
```bash
npm install -D tailwindcss postcss autoprefixer
npx tailwindcss init -p
```
`tailwind.config.js`의 `content` 배열과 `index.css`에 Tailwind 지시어 추가.

### 4-2. shadcn/ui (Next.js + Tailwind에서만)
```bash
cd <프로젝트위치>/<프로젝트명>
npx shadcn@latest init --yes
```

### 4-3. plan/ 폴더 이동
Step 2에서 만든 `plan/` 폴더를 프로젝트 루트 안으로 이동한다:
```bash
mv <임시경로>/plan <프로젝트위치>/<프로젝트명>/plan
```
(plan/을 프로젝트 폴더 생성 전에 만들었다면 이동, 이후에 만들었다면 그냥 경로를 맞춰서 생성)

---

## Step 5: DB 세팅

### Prisma만
```bash
npm install prisma --save-dev
npm install @prisma/client
npx prisma init
```
`prisma/schema.prisma`에 기본 User 모델 추가. DB 종류 물어보기 (PostgreSQL, MySQL, SQLite). SQLite면 `DATABASE_URL=file:./dev.db` 설정.

### Supabase만
```bash
npm install @supabase/supabase-js
```
`lib/supabase.ts` 생성:
```typescript
import { createClient } from '@supabase/supabase-js'
const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!
export const supabase = createClient(supabaseUrl, supabaseAnonKey)
```
`.env.local`에 플레이스홀더 추가. [supabase.com/dashboard](https://supabase.com/dashboard) → Settings → API에서 값 확인 안내.

### Prisma + Supabase
```bash
npm install prisma --save-dev
npm install @prisma/client
npm install @supabase/supabase-js
npx prisma init --datasource-provider postgresql
```
`lib/prisma.ts`와 `lib/supabase.ts` 둘 다 생성. `.env`의 `DATABASE_URL`은 Supabase Dashboard → Settings → Database → Connection string (URI)으로 설정 안내.
```bash
npx prisma generate
```

---

## Step 6: .env.local 정리

DB 선택에 따라 `.env.local`에 필요한 항목이 채워졌는지 확인. 누락 항목은 플레이스홀더로 추가.
`.gitignore`에 `.env`, `.env.local` 포함 여부 확인 — 없으면 추가.

---

## Step 7: Git 초기화 및 GitHub 레포 생성

```bash
cd <프로젝트위치>/<프로젝트명>
git init
git add .
git commit -m "init: project setup"
gh repo create <프로젝트명> --<public|private> --source=. --remote=origin --push
```

`gh` 미인증 시 `gh auth login` 먼저 실행 안내.

---

## Step 8: Vercel 연결

**CLI 없는 경우** 웹 대시보드로 안내:
> 1. [vercel.com/new](https://vercel.com/new) 접속
> 2. GitHub 레포 선택
> 3. Environment Variables에 `.env.local` 내용 추가
> 4. Deploy

Vercel CLI 원하면:
```bash
npm i -g vercel
vercel
```

---

## Step 9: 완료 요약

```
✅ 프로젝트 세팅 완료

📁 위치:     ~/dev/<프로젝트명>
🔧 스택:     <스택 요약>
🗄️  DB:       <DB 선택 / 없음>
📋 기획:     plan/ (overview, features, design, tech, tasks)
🐙 GitHub:   https://github.com/<username>/<프로젝트명>
🚀 Vercel:   (연결됨 / 위의 안내 참고)

⚠️  남은 작업:
- .env.local 값 채우기 (해당 시)
- npx prisma migrate dev --name init (Prisma 사용 시)
- plan/ 내용 계속 업데이트하기

다음:
  cd ~/dev/<프로젝트명> && code .
```

---

## 오류 대응

| 상황 | 처리 방법 |
|------|-----------|
| `gh` 미설치 | `brew install gh` 안내 |
| `gh` 미인증 | `gh auth login` 실행 |
| 프로젝트 폴더 이미 존재 | 다른 이름 제안 또는 덮어쓸지 확인 |
| Node 버전 충돌 | `node --version` 확인, Node 18+ 권장 |
| Prisma generate 실패 | `DATABASE_URL` 재확인 요청 |
| Vercel CLI 연결 실패 | 웹 대시보드로 전환 안내 |

---

## 주의사항

- 모든 커맨드는 Bash 도구로 직접 실행한다 — 사용자에게 복붙하라고 하지 않는다.
- 각 단계 완료 시 짧게 진행 상황 알려준다 ("GitHub 레포 생성됨 ✓").
- `.env` 파일에 실제 시크릿이 들어간 채로 커밋되지 않도록 `.gitignore` 반드시 확인한다.
- 에러가 나면 멈추고 상황 설명 후 해결 방법 제시한다.
