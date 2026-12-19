# Toss (비바리퍼블리카) UX — primary-source inventory

Collected 2026-12-19. Every claim carries a URL and, where possible, a verbatim Korean quote.
Labels: **[P]** = Toss's own publication (toss.tech, toss.im/tossfeed, Apps-in-Toss developer docs). **[S]** = secondary (third-party page quoting a Toss person, talk or book).
Caveat on dates: the search tool's "Date" fields for toss.tech were unreliable (e.g. it showed 2026-04 for a post another toss.tech page dates 2022-11-15). Dates below are only those printed on Toss pages themselves (e.g. "다른 글" lists).

---

## 1. Product / UX principles (Product Principle, "PP")

### 1-0. How many principles? It depends on the publication (four lists found)

| Source | Count | P/S |
|---|---|---|
| 2019 Toss design conference talk (pxd report) | 6 | S |
| 『유난한 도전』 (2022) as transcribed | Simplicity + 3 제품 전략 + 8 UX 원칙 | S |
| toss.tech/article/22546 (likely 2023) | Simplicity + 14 in 3 cost groups | P |
| toss.im/tossfeed/article/tossproductprinciples (undated, among 2025 items) | Simplicity + 10 | P |

Details of the 10-item and 2019 lists follow; the 14-item list is 1a, the book list 1b.

### 10-item list — https://toss.im/tossfeed/article/tossproductprinciples ("What makes a good product?", English, Viva Republica) [P]
Undated on the page; it sits among tossfeed items dated 2025-06 to 2025-08. Latest-looking public list, but "current" is not stated by Toss.
"At the core of our Product Principles is Simplicity. A product should never require users to "know" or "learn" how to use it." / "we have discovered the following 10 principles":
01. **Casual Concept** — "we replace technical jargon with everyday language that anyone can grasp instantly."
02. **Simple Policy** — "No matter how polished the UI, if the rules are complicated, the product will feel complicated."
03. **Value First** — "By clearly communicating its benefits before asking them to act".
04. **Clear Action** — "Without reading a word, users should know exactly what to do next."
05. **Context Based** — "Every product flow should feel natural from beginning to end. A fragmented or forced experience will only push users away."
06. **Easy to Answer** — "Can users answer every question within three seconds? If users find something hard to decide, we provide recommendations. When they can't recall something, we retrieve the information for them. Three simple questions are always better than one difficult one, but none is the best."
07. **Explain Why** — "Never assume what's obvious to us is obvious to users."
08. **One Thing** — "Each page should deliver a single, clear core message, refined to its essentials."
09. **No More Loading** — "Pull all levers to eliminate delays —whether by redesigning flows, improving policies, or adopting new technology."
10. **Minimum Features** — "Adding a new feature often brings more cost than value, and should be a last resort."
Compared with 22546 (my comparison): Less Policy / Simple Policy, Clear Call to Action / Clear Action, One thing per One page / One Thing differ in wording; No Ads Patterns, Personalize, Sleek Experience and Low-cost action do not appear in this list. Toss does not say they were dropped. Separately, the Apps-in-Toss ad policy has a rule named "No Deception (UX Red Rule)"; that is a different rule, not a renamed No Ads Patterns.

### 2019 list — Toss design conference "toss, design, system" (March 2019), talk by 윤성권, as reported by pxd [S]
URL: https://story.pxd.co.kr/1411 (2019-05-07). Six items, verbatim:
- "Casual Concept: 어려운 금융의 개념을 친숙하고 이해하기 쉽게 만들었는가"
- "1 thing per 1 page: 하나의 화면에 하나의 명확한 목표가 드러나는가"
- "Minimum Features: 꼭 필요한 기능인가? 이걸 넣어야만 성장할 수 있나"
- "Clear CTA: 다음 단계로 진행하거나 과업을 완료하기 위한 CTA가 잘 보이고, 바로 누를 수 있는가"
- "Minimum Policy: 고객이 사용을 위해 '알아야 할 것'을 없앨 수 있는가"
- "Mimimum Input: 꼭 필요한 정보만 요구하고 있는가? 최소한의 터치만으로 완료할 수 있는가" (sic, "Mimimum")
→ **"Minimum input" is found only here (2019, secondary)**; it is absent from the book list, from 22546 and from the tossfeed 10. (My reading, not a Toss statement: its idea overlaps Easy to Answer and Low-cost action.)
- Same list, with the same "Mimimum" typo, appears at https://brunch.co.kr/@gksekwjd9875/17 [S] attributed to 『유난한 도전』; the shared typo suggests it was copied from pxd, so it is not an independent second source.

### Name lineage (my synthesis; each name sourced above)
| Theme | 2019 talk [S] | 2022 book [S] | toss.tech 22546 [P] | tossfeed 10 (c.2025) [P] |
|---|---|---|---|---|
| jargon | Casual Concept | Casual Concept | Casual Concept | Casual Concept |
| one message | 1 thing per 1 page | One Thing per One Page | One thing per One page | One Thing |
| features | Minimum Features | Minimum Features | Minimum Features | Minimum Features |
| CTA | Clear CTA | — | Clear Call to Action | Clear Action |
| policy | Minimum Policy | Less Policy | Less Policy | Simple Policy |
| input / effort (my grouping) | Minimum Input | Tap & Scroll | Low-cost action | — |
| questions | — | Easy to Answer | Easy to Answer | Easy to Answer |
| value | — | Value First, Cost Later | Value First | Value First |
| ads | — | No Ads Patterns | No Ads Patterns | — (ad policy: No Deception) |
| context | — | Context-based | Context Based | Context Based |
| why | — | — | Explain Why | Explain Why |
| personalize | — | — | Personalize | — |
| waiting | — | No More Loading | No more loading | No More Loading |
| sleek | — | Sleek Experience | Sleek Experience | — |
The 22546 article is tagged Simplicity23 in a search snippet of its alias https://toss.tech/article/mydoc (so likely 2023), not verified on the fetched page.


### 1a. 14-item list — toss.tech/article/22546 (이지윤, "크고 복잡한 제품, 과감하게 갈아엎기") [P]
URL: https://toss.tech/article/22546

Definition of PP: "Product Principle은 토스 제품의 winning strategy 를 담고 있는, 기준이 되는 제품 디자인의 원칙이에요."

Core: "Simplicity 단순함은 토스 제품의 core principle 입니다. 단순함이란, 사용자가 토스 제품을 사용하기 위해 특별히 '알아야 할 것', '배워야 할 것'이 없으며, 본능적으로 이해할 수 있음을 의미합니다."

Three costs: "이 본능적인 사용을 가능하게 하려면 우리가 고려해야할 세가지 비용이 있습니다. 바로 인지 비용, 심리 비용, 노동 비용이 바로 그것입니다."

14 principles, in three groups, each phrased as a review question (verbatim):

**Group A — "1초만에 이해되게 만들기 (인지적 비용 줄이기)"** (6)
1. **Casual Concept** — "어려운 금융의 개념을 친숙하고 이해하기 쉽게 만들었는가?"
2. **One thing per One page** — "하나의 화면에 하나의 명확한 목표가 들어가는가?"
3. **Clear Call to Action** — "과업을 완료하기 위한 CTA가 명확하게 드러나는가?"
4. **Less Policy** — "고객이 사용을 위해 '알아야 할' 것을 없앨 수 있는가?"
5. **Easy to Answer** — "과업 완료까지의 모든 질문은 3초 안에 대답할 수 있는 것들인가?"
6. **Minimum Features** — "이 기능 없이는 절대 목표를 달성할 수 없나?"

**Group B — "하고 싶게 만들기"** (5) [the page does not label this group with a cost name; mapping it to 심리 비용 is my inference]
7. **Explain Why** — "왜 이 과업을 완료해야하는지 고객에게 충분히 설명했는가?"
8. **No Ads Patterns** — "습관적으로 광고 문법으로 소구하고 있지는 않은가?"
9. **Value First** — "뭐가 좋은지도 모르는데 정보 입력을 요구하거나 비용을 이야기하진 않는가?"
10. **Personalize** — "고객에게 맞춤 경험을 제공했는가?"
11. **Context Based** — "앞 뒤 상황의 맥락이 이어지는가?"

**Group C — "하기 쉽게 만들기"** (3) [mapping to 노동 비용 is my inference, supported by item 13's wording]
12. **Sleek Experience** — "전체 Flow가 물 흐르듯이 진행되는가?"
13. **Low-cost action** — "노동 비용이 더 적게 드는 경험을 만들었는가?"
14. **No more loading** — "핵심 Flow 에서 기다림을 완전히 없앴는가?"

Same article also cites two internal maxims:
- "토스팀 내에서는 '사용자가 우리의 조직 구성(사업)을 알게 하지 마라'는 이야기가 있는데요."
- "토스앱은 사용자가 생각하지 않고 본능적으로 쓸 수 있는 상태인 Simplicity여야 하는데"

### 1b. Book list — 『유난한 도전』 (정경화, 2022) as transcribed by readers [S]
Primary book not read; three independent transcriptions agree:
- https://maily.so/eddy/posts/knrjvlp1rld (newsletter, 2023-02-08, "본 글은 도서 '유난한 도전'에서 발췌한 내용입니다")
- https://disquiet.io/articles/wVs1w2 (2022-12)
- https://brunch.co.kr/@figmaster/8 (2023-09-18)

Structure per the book transcription: Simplicity → "제품 전략" (3) + "UX 원칙" (8).
- 제품 전략: **Casual Concept**, **Minimum Features** ("기능 추가는 목표 달성을 위한 최후의 선택이다"), **Less Policy** ("수많은 정책과 조건으로 복잡해진 제품은 친절한 설명이나 깔끔한 UI로도 극복할 수 없다").
- UX 원칙 (verbatim from maily.so):
  - **One Thing per One Page** : "하나의 화면은 하나의 메시지만 표현한다. 한 화면에 너무 많은 정보를 전달하지 않도록 지우고, 제외하고, 제거한다."
  - **Tap & Scroll** : "핵심 플로우를 누르기(Tap)과 스크롤(Scroll)만으로 구성한다."
  - **Easy to Answer** : "사용자가 마주치는 모든 질문에 3초 안에 대답할 수 있도록 한다. 기억하기 힘든 정보는 알아서 찾아준다."
  - **Value First, Cost Later** : "사용자에게 제품의 가치를 먼저 전달한다. 정보를 입력하는 등 비용을 부과하는 행동은 그 다음의 일이다."
  - **No Ads Patterns** : "광고가 아닌 기능으로 소구한다. 광고 스타일을 사용하지 않을 때 오히려 사용자가 집중하기 쉽다."
  - **Context-based** : "사용자가 서비스를 이용하는 맥락을 고려해 플로우를 만든다. 맥락 없이 이어지는 플로우는 사용자의 이탈을 부른다."
  - **No More Loading** : "사용자를 기다리게 하지 않는다. 이를 위해 정책, UX 플로우, 새로운 기술 등 모든 방법을 동원한다."
  - **Sleek Experience** : "사용자가 의식하지 못할 정도로 매끈한 경험을 설계한다. 모든 시선과 손짓에 어색함이 없도록 배려한다."
- Book (as transcribed) on PP being mutable: "PP는 다만 고정불변의 법칙은 아니다. 시간이 흐르며 새로이 추가되기도, 혹은 너무나 당연해져서 자연히 잊히기도 한다. 그럼에도 단 한 번도 변한 적 없는 핵심적인 가치는 'Simplicity'" and "토스팀은 끊없는 실험을 통해 어떤 화면, 어떤 문구, 어떤 흐름이 사용자의 선택을 받는지 검증해왔고, 그 승리전략(winning strategy)을 PP에 담았다."
- Caution: the brunch author's own remarks (horizontal-swipe data is low, pressed-state shrink effect, USIM delivered in an hour) are that author's observations, not Toss statements.

### 1c. Differences between the two lists
- Only in the book list: **Tap & Scroll**; and the long form "Value First, **Cost Later**".
- Only in 22546: **Clear Call to Action**, **Explain Why**, **Personalize**, **Low-cost action**; grouping by three costs (인지/심리/노동) instead of 제품 전략 / UX 원칙.
- 22546 says "Value First"; the dedicated article (below) says "Value first, cost later".
- Dating: see 1-0 above (2019 talk list, 2022 book list, 22546 likely 2023, tossfeed 10 undated among 2025 items). That Tap & Scroll was dropped is my inference from absence only.

### 1d. Other primary mentions of individual principles
- **Value first, cost later** — https://toss.tech/article/value-first-cost-later (이혜인) [P]: "토스의 제품 디자인 원칙 중에는 Value first, cost later라는 항목이 있어요. 비용을 말하기 전에 가치를 명확하게 전달해야한다는 내용이에요." Case: 내 보험 lookup; a dummy-data preview screen before the long verification funnel → "이 화면을 넣었더니, 조회를 끝내는 사용자 비율이 기존보다 67%나 높아졌어요." Cost heuristics: "질문이 3,4개 이상이면 사용자는 지치기 시작해요." / "5초 내에 답변하기 어려운 질문이라면 사용자가 고민하게 만들어요. (까다로운 비밀번호 조건이나 이메일 주소 등)" / "민감한 질문을 받았을 때 거부감이 커질 수 있어요. ... (연봉 정보 등)". Concreteness: "30%할인이라는 말보다는 치킨 5000원 할인이 더 와닿을 수 있어요."
- **One thing per one page** — https://toss.tech/article/design-motivation (UX Writing Team) [P]: "토스의 제품 원칙 (Product Principle: PP) 중 단 한 가지 메시지에 집중하자는 뜻의 'One thing per one page'라는 항목이 있는데, 토스 제품이 복잡해짐에 따라 이를 충분히 고려하지 않은 경우가 잦아진 거죠." Also describes the weekly **PP 리뷰**: "모든 Product Designer가 4~6명씩 모둠을 이뤄 나뉘어 한 주의 디자인 결과물을 서로 피드백하는 프로그램이에요. 매주 2시간".
- **"Minimum input"** — absent from the book list, 22546 and the tossfeed 10; found only in the 2019 talk list ("Mimimum Input", secondary, see 1-0).

---

## 2. UX writing

### 2a. Writing system, 5 core values, 8 principles — https://toss.tech/article/8-writing-principles-of-toss (김자유, dated 2022-11-15 on other toss.tech pages) [P]
(also reachable as https://toss.tech/article/21022)

Writing system pyramid (abstract → concrete): core values → principles → guidelines → templates → systems. "피라미드 위에서 아래로 내려갈수록 추상적인 개념에서 구체적인 개념으로 내려오는 거예요."
Principle vs guideline: "'의미 없는 단어를 없애자'고 제시하는 게 프린시플이라면, '[혹시]는 의미 없는 단어다'라고 결정하는 게 가이드라인이죠."

**5 core values ("라이팅 코어밸류")**
- **Clear 명확한** — "메이커가 아닌 사용자가 이해할 수 있는 문장을 쓰기 위해 신경 쓰고 있어요."
- **Concise 간결한** — "사용자는 쏟아지는 정보를 모두 읽지 않아요."
- **Casual 친근한** — "토스의 보이스톤이 다른 서비스와 구분되는 데에 결정적인 역할을 하는 가치예요. 금융이나 IT 업계에서 쓰던 어려운 용어와 딱딱한 뉘앙스를 쉽고 친절하게 고쳐 쓰고 있어요."
- **Respect 존중하는** — "전환시키고 싶은 마음에 코스트를 숨기거나 혜택을 더 크게 보이게 만들고 싶을 때가 있어요. ... 당장의 이익을 조금 포기하더라도, 진실되고 사용자를 존중하는 커뮤니케이션을 해야 해요."
- **Emotional 공감하는** — "사용자가 느낄 감정에 공감하고 어떤 감동을 줄 수 있을지 고민해요."

**8 principles ("라이팅 프린시플")** — exact headings as on the page, with each one's question:
1. **Predictable hint** — "다음 화면을 예상할 수 있는 힌트가 있는가?" "종종 결과적으로 사용자가 얻을 수 있는 이익을 설명하느라, 당장 다음 화면에서 무슨 일이 일어날지 쓰지 않게 되는 경우가 있는데요. 사용자에게 밸류를 알려주는 것은 좋지만, 이것이 과하면 사용성을 해칠 때도 있으니 주의해야 해요." (Example: [다른 곳에서 후불결제 하기] led to a brand-survey screen.)
2. **Weed cutting** — "의미 없는 단어를 모두 제거했는가?" "토스에서는 넣든 빼든 의사 전달에 영향이 없는 단어를 잡초라고 불러요. 작은 모바일 화면 안에서는 문장 안에 자라있는 잡초들을 제거하는 게 중요하죠. 우리는 모바일 앱을 쓸 때 읽지 않아요. 스캔하죠." "단, 단순히 글자 수를 줄이는 것보다 의미 없는 단어와 문장을 제거하는 것이 중요해요." (Example word: [앞으로].)
3. **Remove empty sentences** — "의미 없는 문장을 모두 제거했는가?" "공간이 비어보인다거나, 뭔가 허전한 느낌이 든다는 이유로 의미 없는 문구를 쓰는 것도 피해야 하고요."
4. **Focus on key message** — "정말 중요한 메시지만 전달하고 있는가?" "모든 맥락을 설명해주는 것만 친절한 게 아니라, 때로는 정보를 생략해서 필요한 내용만 알려주는 것이 더 친절한 커뮤니케이션일 때가 있어요."
5. **Easy to speak** — "이해하기 어려운 용어나 표현을 사용하지 않았는가?" "한 문장 안에는 가능하면 하나의 메시지만 담아서" "이 원칙의 핵심은 Easy to read가 아니라 speak이라는 점이에요. ... 한자어를 쓰거나, 문어체를 쓰거나, 호흡이 지나치게 긴 문장들이죠."
6. **Suggest over force** (page heading; reposts and the requester's list say "Suggest than force") — "특정 행동을 강요하거나 공포감을 주고 있지 않은가?" "불필요한 공포감을 조성해서 우리가 원하는 방향으로 유도하는 것도 피해야 해요." (Example: exit from account opening must not say '이 혜택을 놓치면 손해보시는 거예요'.)
7. **Universal words** — "모두가 이해할 수 있고 모두에게 무해한가?" "연령, 교육 수준 및 종사 업계에 따라 이해도가 다른 용어를 지양" "이 원칙은 보통 유행어, 은어, 밈 등을 쓸 때 많이 어겨지는데요."
8. **Find hidden emotion** — "단순히 정보를 전달하는 것을 넘어 사용자의 감정에 공감했는가?" (Example: a congratulation push when a loan is fully repaid.)

Evolution: "라이팅 프린시플이 처음부터 여덟 가지는 아니었어요. 네 가지로 시작했다가 잘 지켜지는 원칙은 없애고, 새로운 원칙을 추가하기도 하면서 지금의 프린시플이 완성되었죠." and "지금은 Weed cutting은 문장 안의 잡초를, Remove empty sentences는 화면 안의 잡초를, Focus on key message는 화면 간의 잡초를 없애는 것으로 좀 더 뾰족하게 정의해서 쓰고 있죠."

Name check: the user's list matches all 8 names except #6, whose live heading is "Suggest over force" (reposts from 2022 e.g. https://brunch.co.kr/@thinkaboutlove/403 and https://careerly.co.kr/community/post/72557 [S] write "Suggest than force"; the original title may have been edited — not verified via Wayback).

### 2b. Where the principles came from: A/B tests [P]
- https://toss.im/tossfeed/article/UXwriter-interview (토스피드 interview with 김자유): "Writing Principle이 데이터를 기반으로 만들어진 원칙이에요. 여러 시안을 A/B 테스트하면서 쌓인 위닝 전략을 모아 원칙으로 정의했죠. 물론 정성적 어필이 필요한 영역이기 때문에, 모든 의사 결정을 데이터 기준으로만 하지는 않아요." and "실제로 전달하는 가치보다 부풀리거나 ... 자극적으로 만든 알림이 클릭률은 더 높을 수 있지만, 토스가 지향하는 바는 아닌 것처럼요."
- https://toss.tech/article/1st_uxwriter (김자유): "그동안 디자이너분들이 실험했던 화면들을 다 모아서 '이렇게 썼더니 이기더라'라는 규칙을 만들었어요. ... 그게 라이팅 프린시플의 초기 버전이었어요."

### 2c. Voice/tone rules (해요체, 과도한 경어, 능동형, 긍정형) — Apps-in-Toss UI/UX guide [P, partner-facing]
URL: https://developers-apps-in-toss.toss.im/design/consumer-ux-guide (Markdown: .../consumer-ux-guide.md; English: https://developers-apps-in-toss.toss.im/landing-page/landing-page-en/design/consumer-ux-guide)
Scope: rules Toss imposes on third-party mini-apps inside Toss; "본 가이드라인은 토스 앱의 보이스톤을 적용한 문구를 쓸 수 있도록 제공된 지침이에요." Non-compliance blocks review: "기준을 지키지 않았거나 다크패턴이 확인되면 검수가 승인되지 않고".

Five rules (headings verbatim):
1. **해요체** — "제품 안의 모든 문구는 '해요체'로 써요. 일관성 있는 사용자 경험을 만들 수 있도록 상황, 맥락을 불문하고 모든 문구에 해요체를 적용해주세요."
2. **능동적 말하기** — "제품 안에서 최대한 능동형 문장을 써주세요. 수동형 문장은 특정 상황에서만 쓰는 게 좋아요." Swaps: "`됐어요` → `했어요`", "'~었' 빼기", "동사 바꿔쓰기".
3. **긍정적 말하기** — "부정적 커뮤니케이션을 최대한 줄이고 긍정형 문장을 써주세요. 예 : 안 돼요, 없어요 (X) → ~하면 할 수 있어요 (O)"; "서비스는 쓸 수 있지만, 특정 혜택은 받을 수 없을 때 → 긍정형 문장 / 사용자는 스캔하기 때문에 제품 전체를 쓸 수 없다고 이해하기 쉬워요." Dialog rule: "다이얼로그 왼쪽 버튼은 닫기로 문구를 통일해요. 취소는 사용자가 하고 있는 작업이 취소된다고 오해할 수 있어 쓰지 않아요."
4. **캐주얼한 경어** — "제품 안에서 '~시겠어요?', '시나요?', '~께' 같은 과도한 경어를 쓰지 않아요. 최대한 캐주얼하고 친근한 말투를 쓰는 게 좋아요." Swaps: "동사에서 '~시' 빼기", "'계시다' → '있다'", "'여쭈다' → '확인하다', '묻다'", "'께' → '에게'". When removing ~시 sounds odd: "파악하고 싶은 정보를 '주어'로 써서 문장을 새롭게 써보세요."
5. **'{명사} + {명사}' 쓰지 않기** — "한자어 명사를 풀어서 동사 형태로 쓸 수 있어요." / "'{명사}가 {명사}해서' 형태로만 풀어줘도 더 캐주얼하게 쓸 수 있어요."
Plus: "'되어요'는 모두 '돼요'로 통일해서 써주세요" because of "모바일 화면의 좁은 공간".
Before/after sentence pairs on this page are images; only the textual swaps above are quotable.

### 2d. Why 해요체 — what Toss actually says [P]
- Consistency: Apps-in-Toss guide above ("일관성 있는 사용자 경험을 만들 수 있도록").
- Branding, explicitly not metrics: https://toss.tech/article/1st_uxwriter — "지표에는 크게 영향을 주지 않지만 브랜딩 적으로 임팩트 있는 해요체 적용 같은 거요." and "지금 해요체가 토스의 톤을 구성하는 데에 가장 큰 역할을 하고 있지만, 제가 처음부터 말투를 고쳐야 한다고 설득했다면 아무도 공감하지 않았을 것 같거든요."
- One voice across many products: tossfeed interview — "토스의 각 서비스들을 만드는 프로덕트 디자이너가 모두 달라요. ... 하지만 사용자는 토스를 '하나의 서비스'로 받아들입니다. 비슷한 보이스 톤이 유지되어야 이용하는 입장에서도 혼선이 줄어들어요."
- Early voice chart (from 1st_uxwriter): "어투: 문장형(명사형X), 청유형 문장(강요나 지시X)"; "제품 콘셉트: Reliable, 안심하고 돈을 맡길 수 있을 정도의 신뢰감".
- No Toss page found that argues 해요체 over 합니다체 on readability or age grounds.

### 2e. Before/after examples that are quotable as text
- [S, news quoting SLASH22 talk] https://byline.network/2022/06/08-88/ — "'5000원 송금이 완료되었습니다'라는 문장은 ... 한자어, 수동형 표현, 딱딱하게 느껴지는 어미가 포함됐다. 토스는 보이스톤 메이커를 사용해 이 문장을 '5000원을 보냈어요'라는 문장으로 바꿨다." Voice-tone maker rules: "명령조로 작성된 어미를 해요체로 통일한다. 수동형 문장을 능동형 문장으로 고치는" ; exceptions: "한자 표현이더라도, 이해를 도울 경우 사용한다."; lint in Java/Kotlin/XML.
- [P] Error message: "비밀번호를 틀렸어요 (X) / 김토스님의 정보가 아니에요 (O)" — https://toss.tech/article/21021
- [P] Weed cutting: word [앞으로]; guideline example word [혹시] — 8-writing-principles page.
- [P] Loan repayment push: original "'대출 잔액이 줄어들었으니 확인해보세요' 정도" → added "'갚느라 고생 많으셨다'는 내용" → "지표가 엄청 좋아졌어요" — tossfeed interview.
- [P] TDS bottom-sheet writing rules (tossfeed interview): "바텀 시트라는 컴포넌트 내 타이틀은 한 줄로, CTA가 하나일 때 액션을 요청하는 문구는 '~하기'로, 다음 화면으로의 전환을 위한 문구는 '확인', '다음'으로, 두 개일 때 취소 버튼에는 '취소'가 아닌 '닫기'나 '다음에'를 쓰기로."

### 2f. Error messages — 6 principles — https://toss.tech/article/21021 (김자유) [P]
Top value: "에러 메시지를 쓸 때 가장 중요한 가치는 Navigating, 즉 '사용자가 다음 단계로 무엇을 해야 할지 안내하고 있는가'예요." Content: 상황 설명 / 이유 / 해결책.
1. "최고의 에러는 발생하지 않는 것" (fix the flow — hide own contact from contact-transfer list — instead of the copy)
2. "적절한 컴포넌트 쓰기" ("토스트는 3~5초 사이에 사라지는 컴포넌트인데, 너무 많은 내용이 담겨있죠. 이때 다이얼로그를 써서"; don't use red for non-urgent cases)
3. "스스로 해결할 수 있는 방법 알려주기" ("원칙들 중 가장 중요한 내용")
4. "사용자 입장에서 이해할 수 있는 언어로 쓰기"
5. "쉽게 해결할 수 있게 도와주기" (one-tap 고객센터 button)
6. "부정적인 감정 최소화하기" ("~해야 해요라고 강요하는 듯한 말투보다, ~할 수 있어요라고 권유하는 말투")
Security exception acknowledged: "해커에게도 정보를 알려줄 수 있다는 위험이 있어 일부러 모호하게 메시지를 쓰는 경우도 있는데요. 그럼에도, 적어도 이게 사용자가 스스로 해결할 수 있는 문제인지 아닌지 정도는 알려주어야 해요."

---

## 3. Concrete interaction obsessions

### 3a. Speed / waiting
- PP **No more loading** — "핵심 Flow 에서 기다림을 완전히 없앴는가?" (https://toss.tech/article/22546) [P]; tossfeed 10: "Long wait time drifts users away. Pull all levers to eliminate delays" [P]; 남영철 PO on the transfer flow: "이 과정을 지나는 중에는 '로딩'은 거의 없도록 구현했습니다" (https://toss.im/tossfeed/article/importance-simplicity) [P]; book form "사용자를 기다리게 하지 않는다. 이를 위해 정책, UX 플로우, 새로운 기술 등 모든 방법을 동원한다." (maily.so transcription) [S].
- Loan-review loading screen — https://toss.tech/article/interaction (박연주/김지혜, Interaction Designers) [P]: "기존 디자인은 2~30초 동안 로딩 이미지만 보여주는 화면이었어요. 화면의 정보가 가짜 정보라고 생각했던 유저 인터뷰에서 힌트를 얻어, 실시간으로 실제 상품들을 보여주고 신뢰감을 전달한 후 ... 결과적으로 대출 실행률까진 영향을 미치지 못했지만, 화면 이탈률과 결과화면 도달률 지표가 소폭 좋아졌고".
- Apps-in-Toss guide: do not fake waiting — "기다릴 필요가 없는데 로딩 애니메이션을 사용하는 경우 사용자가 상황을 오해할 수 있어요." (https://developers-apps-in-toss.toss.im/design/consumer-ux-guide) [P]
- Frontend evidence (engineering, not a UX principle statement):
  - https://toss.tech/article/faster-initial-rendering [P]: "최대한 그릴 수 있는 영역을 미리 그림으로써 사용자는 흰 화면을 마주하지 않고 바로 제품을 만나는 것과 같은 느낌을 받을 수 있습니다." (FP→LCP 484ms → 0ms) — from search snippet; page not fetched in full.
  - https://toss.tech/article/52999 [P, snippet only]: skeleton heights matched to content to cut layout shift ("레이아웃 이동값도 0.138에서 0.036으로").
- "1초" as a literal latency target: NOT FOUND. "1초" appears only as the cognitive-cost group name "1초만에 이해되게 만들기" in 22546 (comprehension, not load time).

### 3b. Reducing input / cost of answering
- PP **Easy to Answer** ("3초 안에", 22546) and **Low-cost action** (22546) [P].
- Value-first article heuristics: 3–4 questions → fatigue; "5초 내에 답변하기 어려운 질문" → hesitation; sensitive fields cost more (https://toss.tech/article/value-first-cost-later) [P]. Note the two thresholds differ (3초 in PP, 5초 here).
- Book form of Easy to Answer adds "기억하기 힘든 정보는 알아서 찾아준다." [S]
- Sign-up — https://toss.tech/article/signup (임경우, 2023-09-12) [P, verified]: removing the contacts permission ("실험 안 : 필요한 권한만 받기(Android 3개, iOS 1개)") gave "가입 전환율은 거의 차이가 없었어요. 가입 의지가 부족한 사람에게는 요구의 개수가 허들이 아니라, 요구 자체가 허들이었던 거죠." Removing the intro screen ("첫 화면에 인트로가 있는 게 보편적인 경험") and asking the name first: "이번에도 가입 전환율은 거의 차이가 없었어요."
- Amount input: TDS React Native docs (https://tossmini-docs.toss.im/tds-react-native/llms-full.txt, downloaded) [P, developer doc] — `NumberKeypad` "숫자를 입력할 수 있는 가상 키패드예요. 금액 입력, PIN 번호 입력 등에 사용해요."; `AmountTop` "금액이나 중요한 숫자를 크게 강조하여 표시하는 데 사용해요. 송금, 결제, 잔액 확인 등의 화면에서 유용해요." First screen = amount field only (importance-simplicity: "첫 화면에는 단 하나의 명확한 입력창만 존재합니다. 바로 '송금할 금액 입력' 창"). A Toss statement about a "만원" unit button or amount shortcuts: NOT FOUND (searched toss.tech/toss.im with 키패드·금액 입력·만원).
- "Minimum input" as a named principle: only in the 2019 talk list (pxd report, secondary; see 1-0): "꼭 필요한 정보만 요구하고 있는가? 최소한의 터치만으로 완료할 수 있는가". Primary statements of the same idea: importance-simplicity — "단 한번의 터치도 줄일 수 있게 세심하게 입력창을 구현했습니다", no ID/password ("ID와 패스워드를 입력하고 기억할 필요도 없는데요"); tossfeed 10 Easy to Answer — "When they can't recall something, we retrieve the information for them."

### 3c. One task per screen — and its limit
- PP **One thing per One page** (22546; design-motivation) [P].
- Counter-evidence in Toss's own testing — https://toss.tech/article/terms (한다정, Visual Designer, Toss Bank loan disclosure) [P]: "한 화면에 하나씩 보여주는 방식은 어려웠어요. 이미 실험해 봤지만 기존 방식보다 좋은 결과를 얻지 못했어요." and "이전에 한 문장씩 나눠 보여주는 방식도 실험했지만, 기존안보다 전환율이 낮았어요." The winning design kept the whole document on one "paper" and moved a camera over it: "기존에는 퍼널을 완료하기 위해 4번만 누르면 됐지만, 이제는 8번으로 두 배나 늘어났거든요. 그런데 전환율은 오히려 4.6%p 올랐어요." Reason given: "똑같이 8번을 누르더라도 여러 화면을 차례로 넘기는 것과 한 장의 종이 위에서 읽는 건 다르게 느껴졌던 거예요."
- Same article: a 90% conversion rate was judged meaningless because usability tests showed people skipped the text: "기존 화면의 전환율이 90%라는 것은 화면이 제 역할을 잘하고 있다는 증거가 아니었어요."

### 3d. CTA, bottom sheet, dialog
- PP **Clear Call to Action** (22546) [P]; Predictable hint (writing) [P].
- Apps-in-Toss dark-pattern list [P, partner-facing], each a launch blocker:
  1. "서비스에 진입하자마자 바텀시트가 뜨는 경우" (incl. notification-consent sheets)
  2. "뒤로 가기 버튼을 눌렀을 때, 이전 화면을 막는 바텀시트가 뜨는 경우"
  3. "나갈 수 있는 선택지가 없는 경우"
  4. "예상하지 못한 순간에 광고가 노출되는 경우"
  5. "CTA 버튼만 보고 다음 행동을 예상할 수 없는 경우" — "화면에서 이미 설명한 가치를 CTA에 똑같이 반복해서, 버튼을 눌렀을 때 어떤 화면이나 행동으로 이어지는지 알 수 없는 경우예요." / "CTA 위에 과장되거나 중복된 보조 설명을 함께 노출하면 버튼의 역할이 흐려지고".
  Rationale: "UX 가이드라인은 창의성을 제한하기 위한 규칙이 아니라, 사용자에게 예측 가능하고 편리한 경험을 제공하기 위한 최소한의 기준이에요."
- TDS bottom-sheet copy rules (tossfeed interview, quoted in 2e) [P]: one-line title; single CTA "~하기"; "확인"/"다음" for transitions; secondary button "닫기"/"다음에", not "취소". Apps-in-Toss: dialog left button = "닫기".
- Error component choice: toast vs dialog (21021, "토스트는 3~5초 사이에 사라지는 컴포넌트") [P].
- Bottom-fixed CTA — TDS Mobile docs (https://tossmini-docs.toss.im/tds-mobile/llms-full.txt, downloaded and grepped) [P, developer doc]: "`BottomCTA` 컴포넌트는 사용자 인터페이스(UI)에 표시되는 호출 버튼(Call-to-Action)이에요. 주로 사용자가 특정 작업을 완료할 수 있도록 도와줄 때 사용하죠. 보통 페이지 하단에 항상 고정되어 있어서, 긴 스크롤이나 키보드 입력 시에도 손쉽게 접근할 수 있어요." `FixedBottomCTA` "화면 하단에 고정된 CTA버튼을 표현할 때 사용해요"; options `hideOnScroll`, `fixedAboveKeyboard`. This documents the component; a principle-level sentence saying every screen *must* use a bottom-fixed full-width CTA: not found after searching toss.tech, tossmini-docs and Apps-in-Toss.
- Bottom sheet — same TDS Mobile docs [P]: overlay choice table — useDialog "사용자의 주의가 필요한 중요한 정보나 결정을 요구할 때", useToast "일시적인 알림이나 피드백을 표시할 때", useBottomSheet "추가 정보나 작업을 화면 하단에서 표시할 때"; and "주의: 바텀시트 외부 영역 클릭 시 사용자의 액션을 취소하고 `BottomSheet` 컴포넌트가 닫히는 것이 권장되는 동작이에요." / "주의: 뒤로가기 동작 발생 시 사용자의 액션을 취소하고 바텀시트가 닫히는 것이 권장되는 동작이에요." A/B evidence: Android menu beat bottom sheet by 10% item CTR (tds-component-making, verified).

### 3e. Motion, touch feedback, haptics
- https://toss.tech/article/interaction [P]: motion is not decoration — "인터랙션은 유저에게 더 명확한 피드백을 줄 수 있고, 유저가 어떤 행동을 해야 되는지 더 직관적으로 보여줄 수도 있고, 화면 안에서 어떤 일이 일어나고 있는지 쉽게 전달할 수도 있거든요." First app-wide change was the touch effect: "유저가 화면을 누를 때 회색 배경만 나오는 것이 아니라 더욱 눌리는 느낌이 나도록 간단한 모션을 추가했는데요." Cross-platform motion library **Rally**; easing tokens ("bezier.expo, spring.quick"); rules "모션의 easing을 bezier랑 spring 두 가지를 사용하자", "하나의 타겟엔 하나의 모션만 붙일 수 있다". When motion is worth it: "정적인 UI로도 전달할 수 있는 가치라면 인터랙션은 Good to have가 되거든요." Many motion experiments shipped nothing: "전체 탭의 사이드바, 신분증 인식 화면, 카드 발급 화면 등 지표 변화가 없어 전체 배포를 하지 못한 적도 많았어요." Haptics only mentioned as a prototyping need: "토스는 변수, 햅틱 등의 기능이 꼭 필요해서 Protopie를 주로 사용하는데".
- https://toss.tech/article/toss-design-system [P]: menu component — blur background, appearance tuned by "투명도와 위치, 속도, 가속도"; tip: "터치하는 경우에 인터랙션을 어떻게 대응하고 있나요? 배경이 한 단계 진해진다거나 진동이 울리는 방법이 있어요."
- Apps-in-Toss graphics rules [P]: "장식적인 효과나 이펙트는 사용하지 마세요. 의미 없는 묘사, 파티클, 과한 그라데이션 같은 요소는 화면을 복잡하게 만들고"; "한 화면에 그래픽을 많이 사용하지 마세요"; "부정적이거나 호소하는 감정 표현은 피해주세요 ... 다크 패턴에 해당해요".
- A published Toss haptic-feedback rule set: NOT FOUND after searching toss.tech / tossmini-docs / Apps-in-Toss and grepping both TDS llms-full.txt files (React Native and Mobile) for 햅틱/haptic/진동 (zero hits).

### 3f. Consent / terms
- https://toss.tech/article/terms [P] (above): legal text cannot change ("내용은 바꿀 수 없었어요. 법으로 정해진 문구라"), so the reading experience was redesigned: highlighter on key clauses, camera pan over a two-column page, final zoom-out. Cuts made on one criterion: "종이라는 콘셉트에 잘 어울리는지가 아니라, 사용자가 내용을 이해하는 데 도움이 되는가 였어요."
- Simplicity 4 session list — https://toss.tech/article/35921 [P, snippet]: "동의 화면도 간결해질 수 있을까 ... 각종 법적 제한 때문에 자유롭지 않은 동의 화면 디자인."
- https://toss.tech/article/32823 [P, verified]: story-framed consent with 4 more pages beat the shorter version: "페이지 수가 4장 더 많았던 A버전이 더 짧은 B버전에 비해 약관 동의율이 9.1%p 더 높았어요."

### 3g. Accessibility
- https://toss.tech/article/toss-design-system [P]: accessibility is built into components so product teams don't re-decide it — "컴포넌트 자체가 더 큰 텍스트 기능과 보이스 오버 등의 기능에 대응하도록 스펙을 설정한다면 사일로에서는 이를 신경 쓰지 않아도 돼요." Larger text: "원래는 단어 단위로 개행하는데, 텍스트가 커지면서 차지하는 영역을 줄일 수 있도록 글자 단위로 개행하도록 해요. 또한 텍스트만 커지지 않고 아이콘의 크기도 같이 자연스레 커질 수 있도록". Screen readers: "5가지 규칙을 정해 각 플랫폼에 맞게 개발해두어요" (focus on open/close, invisible close button, don't read trailing icons). Alt text tip: "아이콘 버튼의 경우 필수적인데, 모양을 설명하기보다는 기능을 설명하면 좋아요." Senior VoC drove a scroll-affordance fade.
- https://toss.tech/article/toss-design-system-guide [P, snippet]: accessibility spec placed at the bottom of every component guide; checklist includes "더 큰 텍스트, 다크모드", and "보이스오버 사용성, 동작 줄이기".
- https://toss.tech/article/voiceover_usability (접근성 업무일지 #1) [P, snippet]: label/role/state; "토스에서는 시각장애인 사용자를 대상으로 꾸준히 UT(사용성 테스트)를 진행해오고 있어요."
- https://toss.tech/series/universal_design (series index) and https://toss.tech/article/A11y_Fundamentals (public a11y doc) [P, snippets].
- Simplicity 4 session list [P, snippet]: "2,800만 명이 쓰는 앱에서 7,000명의 스크린 리더 사용자 경험까지 챙기기 위해".

### 3h. Choice reduction
- https://toss.tech/article/21004 (박다롱, "추천할 때는 제일 좋은 것 하나면 된다", 2023-03-23) [P, verified]: "제 예상과는 다르게 한 개만 보여준 B안이 카드 신청 전환율이 더 좋았어요. 여러개의 카드를 제안하게 되는 경우, 사용자들이 더 많이 고민하게 되었던 것 같아요." The author flags the test as weak: "사실 각각 컨셉에 맞는 화면을 구성하느라 실험의 변수가 잘 통제되어있진 않았어요."
- Nuance — https://toss.tech/article/45391 (토스뱅크 PD 전누리) [P, verified]: a "fewer options" variant lost ("클릭률은 10% 이상, CVR은 3% 이상" down) because "오히려 기존안이 선택지가 더 적었던 거예요. CTA 버튼이 하나였거든요."
- First screen — https://toss.im/tossfeed/article/importance-simplicity (남영철 PO, "토스는 왜 단순함에 집착할까?") [P]: listing many services on the first screen failed ("사용자 수나 매출에 변화가 없었습니다 ... 화면에 무언가를 더 많이 넣어도 고객이 인지하지 않는다는 사실을 발견했습니다"); the final design kept only the amount field: "서비스가 다양해지고 복잡해진 만큼, 첫 화면은 오히려 더 단순해야 한다는 결론이었습니다." Same interview: "가입과정의 모든 화면에서 고객이 해야 할 일을 단 하나로 철저히 제약 ... 다음 단계로 넘어가기 위해 눌러야 할 버튼은 꼭 하나씩만 있고"; "경고 문구를 화면에 채워 넣기 보다는 고객이 실수를 했을 때만 무엇이 잘못되었는지 알려주고"; "사용자에게 인증을 요구하는 것은 마지막까지 미루고".

### 3i. A/B testing and how UX is measured
- Principles are distilled from experiments: PP "끊없는 실험을 통해 ... 그 승리전략(winning strategy)을 PP에 담았다" (book, [S]); Writing Principle "여러 시안을 A/B 테스트하면서 쌓인 위닝 전략" (tossfeed interview, [P]); 2019 talk: "탭의 유무나 버튼 내의 문구를 가지고 A/B 테스트를 하는 등" (https://story.pxd.co.kr/1411, [S]).
- Design-system decisions gated by A/B — https://toss.tech/article/tds-component-making [P, verified]: "토스는 실험 문화가 잘 만들어진 곳이에요." "기존 대비 클릭율이 높거나 변화가 없다 → 시스템화 한다. / 기존 대비 클릭율이 적다 → 시스템화 하지 않는다." Menu vs bottom sheet: "Android는 바텀시트보다 메뉴에서 아이템 클릭율이 10% 더 높음".
- Experiment archive — https://toss.tech/article/launching-product-in-one-day [P, snippet]: internal tool classifying past A/B tests "개인화, 광고, 이탈 방지, 동의 얻기, 소셜 프루프 등의 전략별로".
- Limits of metrics, stated by Toss:
  - Writing: higher-CTR but inflated push copy rejected — "클릭률은 더 높을 수 있지만, 토스가 지향하는 바는 아닌 것처럼요" (tossfeed interview) [P].
  - 해요체 adopted though "지표에는 크게 영향을 주지 않지만" (1st_uxwriter) [P].
  - Motion shipped without metric gain when "정성적으로도 더 좋은 경험이라는 사일로의 공감대가 있어서" (interaction) [P].
  - 90% conversion judged meaningless without comprehension (terms) [P].
  - Sign-up permission cut and intro removal both gave "거의 차이가 없었어요" in conversion (signup) [P].
- Qualitative research: PP 리뷰 weekly (design-motivation) [P]; screen-reader UT (voiceover_usability) [P]; user interviews behind the value-first and loan-loading cases [P].

### 3j. Ads / dark patterns
- Apps-in-Toss ad policy (Korean) — https://developers-apps-in-toss.toss.im/guide/monetization/in-app-ad.md [P, partner-facing; table verified by downloading the .md and grepping lines 467–474]: "광고도 토스의 UX 원칙을 따라야 해요." Table: **Simplicity** ("광고는 명료해야 하며, 추가 설명 없이 의미를 이해할 수 있어야 함"), **Clear Action** ("광고 클릭 후 어떤 행동이 발생할지 사용자가 예측 가능해야 함"), **No Deception (UX Red Rule)** ("광고가 예상하지 못한 순간, 형태, 위치에서 등장하거나 사용자를 오인하게 해서는 안 됨"), **Value First** ("결제/계좌 개설 흐름 중 광고 삽입 금지").
- PP **No Ads Patterns** (22546; book) [P/S].
- **Product Ethics Principle** — https://privacy.toss.im/principle [P]: "고객을 속이지 않고, 선택을 강요하지 않습니다. 꼭 알아야 할 정보를 숨기지 않으며, 거부할 권리를 보장합니다." Talk: "토스만의 제품 윤리 원칙 탄생기" (Head of UX 정희연, PD 김명지), Simplicity 23 — https://simplicity-23.toss.im/sessions/8 [P, video only]. Attendee notes [S] https://studiodebbbie.tistory.com/entry/토스-심플리시티-23-toss-simplicity-23-컨퍼런스-후기-3 (2023-06-23): "배경: 전환율 위주의 product principle: 의도와 다르게 부정적 반응 등장 > 부정,VOC 바이럴 > 다크패턴 등장"; "6원칙: 거부, 감정존중, 알 권리, 정보 통제권, 다양한 감수성, 접근성"; "두개가 부딪힌다면 윤리를 바탕으로 pp를 생각하도록".

---

## 4. When a principle applies, and published reversals

### 4a. Toss says principles are mutable
- 윤성권 (2020-04-29) — https://toss.im/tossfeed/article/bank-team-interview [P]: "토스팀에서의 '원칙'이란 변하지 않는 십계명 같은 것이 아닙니다. 시대의 흐름에 맞게 더 나은 방향으로 진화하는 원칙이에요."
- Book [S]: PP "새로이 추가되기도, 혹은 너무나 당연해져서 자연히 잊히기도 한다" while Simplicity never changed.
- Writing principles: started with four, well-kept ones removed, Weed cutting split into three (8-writing-principles) [P].
- Lists themselves changed (table in 1-0): Minimum Input and Tap & Scroll disappear; No Ads Patterns, Personalize, Sleek Experience, Low-cost action absent from the 2025 official 10. That they were *retired* is my inference from absence, not a Toss statement.

### 4b. Scope statements and exceptions published by Toss
- Writing principles are directional, not pass/fail: "프린시플만으로는 이 문장이 옳다 그르다를 무 자르듯 구분하기는 어렵다" (8-writing-principles) [P].
- Mobile scope: Weed cutting is justified by "작은 모바일 화면"; 되어요→돼요 by "모바일 화면의 좁은 공간" [P]. No Toss statement found on whether PP apply to desktop/web.
- Finance scope: Casual Concept is defined around "어려운 금융의 개념" (22546) [P]; UX writer's goal "Zero Jargon ... 금융 업계의 어려운 전문 용어를 전부 바꾸는 일" (tossfeed interview) [P].
- First encounter: "사용자는 처음 만난 화면에서 얻게될 이익과 지불할 비용을 본능적으로 저울질하거든요" (value-first) [P]. No statement found restricting any PP to first-time users.
- Voice exceptions (Apps-in-Toss) [P]: passive allowed for 서비스 종료/기간 만료, effects on the user (연체, 해지, 적용), and reassurance; honorific "시나요?/셨나요?" allowed when using the user's context, guessing the user's situation, or asking for goodwill (surveys); negative phrasing allowed when a service is unavailable by policy, when only some features are unavailable, and for reassurance. Also: "주기적으로 종료가 반복되는 제품에는 '종료돼요'를 쓰지 않아요."
- Error-message security exception (21021) [P].
- Cost exception: server error strings shown unedited because matching tone for hundreds of API errors was too costly — "과감하게 라이팅을 맞추는 것을 포기하고 서버에서 받는 그대로 보여주기로 결정했어요" (22546) [P].
- Interaction only when it adds something static UI can't: "정적인 UI로도 전달할 수 있는 가치라면 인터랙션은 Good to have가 되거든요" (interaction) [P].
- Ethics over PP when they conflict (Simplicity 23, attendee notes) [S].

### 4c. Published cases that cut against a principle's naive reading
Toss does not call any of these a reversal of a principle; the grouping is mine. The only changes Toss itself describes are: writing principles grew from four to eight (8-writing-principles), "원칙 ... 십계명 같은 것이 아닙니다" (bank-team-interview), and, secondary only, the Simplicity 23 ethics talk placing ethics above PP.
1. **One-per-screen lost** for legal disclosures; whole document with a moving camera won despite doubling taps (+4.6%p) — toss.tech/article/terms [P].
2. **More steps won**: value-first preview screen added one screen (+67% completion) — value-first-cost-later [P]; story consent with 4 more pages (+9.1%p consent) — toss.tech/article/32823 [P]. Lesson stated (value-first article): "단계를 줄여서 비용을 낮춰야겠다고만 생각했었는데, 가치를 먼저 이야기하는 것이 얼마나 강력한지 알게 된 실험이었어요."
3. **Value vs predictability**: Predictable hint warns that over-selling value can hide what happens next — "이것이 과하면 사용성을 해칠 때도 있으니" [P]; Apps-in-Toss bans CTAs that repeat the value instead of naming the action [P].
4. **More on the home screen failed**, first screen made simpler (importance-simplicity) [P].
5. **Fewer choices lost** when the variant actually added a button (45391) [P].
6. **Thresholds differ**: 3초 (Easy to Answer; tossfeed 10) vs 5초 (value-first heuristics) [P].
7. **"No more loading" vs honest waiting**: where waiting is unavoidable (loan review), Toss shows real content during the wait rather than a bare loading image ("기존 디자인은 2~30초 동안 로딩 이미지만 보여주는 화면이었어요", interaction) [P]; Apps-in-Toss forbids loading animations when no wait is needed [P].

---

## 5. URLs consulted

Primary (Toss's own):
- https://toss.im/tossfeed/article/tossproductprinciples — official 10 Product Principles, English; core source for item 1. [P]
- https://toss.tech/article/22546 (alias /mydoc) — 이지윤 case study + full 14-item PP checklist in 3 cost groups. [P]
- https://toss.tech/article/value-first-cost-later — Value first, cost later case (+67%), input-cost heuristics. [P]
- https://toss.tech/article/design-motivation — One thing per one page; PP 리뷰 format. [P]
- https://toss.tech/article/8-writing-principles-of-toss (=/21022) — 5 core values, 8 writing principles, evolution from 4. [P]
- https://toss.tech/article/21021 — 6 error-message principles, Navigating. [P]
- https://toss.tech/article/1st_uxwriter — origin of writing principles in A/B wins; 해요체 for branding not metrics. [P]
- https://toss.im/tossfeed/article/UXwriter-interview — Writing Principle from A/B tests; TDS copy rules; loan-repayment push. [P]
- https://developers-apps-in-toss.toss.im/design/consumer-ux-guide(.md) — partner UI/UX guide: dark patterns, 5 voice rules + exceptions, graphics. [P, partner-facing]
- https://developers-apps-in-toss.toss.im/guide/monetization/in-app-ad.md — ad policy table incl. No Deception (UX Red Rule). [P, partner-facing]
- https://toss.im/tossfeed/article/importance-simplicity — 남영철 PO interview: why Toss obsesses over simplicity; home-screen experiment. [P]
- https://toss.im/career/article/tossbank-product-vision — PP as winning strategy, Simplicity most important (2023-07). [P]
- https://toss.im/tossfeed/article/bank-team-interview — 윤성권: principles are not commandments (2020-04-29). [P]
- https://toss.tech/article/interaction — interaction team, Rally, touch effect, loan loading screen. [P]
- https://toss.tech/article/terms — legal disclosure redesign; one-per-screen lost; +4.6%p. [P]
- https://toss.tech/article/toss-design-system — accessibility built into TDS menu component (larger text, screen reader). [P]
- https://privacy.toss.im/principle — one-sentence Product Ethics Principle. [P]
- https://simplicity-23.toss.im/sessions/8 (=/toss.tech/article/27190) — product-ethics talk page, video only. [P]
- Verified by download + grep: toss.tech /21004 (one recommendation, 2023-03-23), /45391 (experiment tips; fewer-choices variant lost), /signup (임경우, 2023-09-12; permission cut and intro removal no effect), /tds-component-making (A/B gate for components), /32823 (story consent +9.1%p). [P]
- https://tossmini-docs.toss.im/tds-react-native/llms-full.txt — TDS RN component docs: NumberKeypad, AmountTop; no haptic/bottom-sheet text. [P, developer doc]
- https://tossmini-docs.toss.im/tds-mobile/llms-full.txt — TDS Mobile docs: BottomCTA/FixedBottomCTA, BottomSheet recommended close behaviour, overlay choice table; no haptic text. [P, developer doc]
- Snippet-only (search previews, not fetched): toss.tech /launching-product-in-one-day, /voiceover_usability, /toss-design-system-guide, /series/universal_design, /A11y_Fundamentals, /35921 (Simplicity 4 sessions), /faster-initial-rendering, /52999. [P]

Secondary:
- https://maily.so/eddy/posts/knrjvlp1rld — transcription of 『유난한 도전』 PP section (3+8). [S]
- https://disquiet.io/articles/wVs1w2 — same book list. [S]
- https://brunch.co.kr/@figmaster/8 — same book list + author's own observations (not Toss evidence). [S]
- https://story.pxd.co.kr/1411 — 2019 Toss design conference report; only source for "Minimum Input". [S]
- https://brunch.co.kr/@gksekwjd9875/17 — same 2019-style list, attributed to the book (snippet). [S]
- https://byline.network/2022/06/08-88/ — news report of SLASH22 voice-tone-maker talk ("5000원 송금이 완료되었습니다"→"5000원을 보냈어요"). [S]
- https://studiodebbbie.tistory.com/entry/토스-심플리시티-23-toss-simplicity-23-컨퍼런스-후기-3 — Simplicity 23 notes: 6 ethics principles, ethics over PP. [S]
- https://brunch.co.kr/@thinkaboutlove/403, https://careerly.co.kr/community/post/72557 — reposts showing "Suggest than force" spelling (snippets). [S]
- https://brunch.co.kr/@thinkaboutlove/396, https://u-comensee.tistory.com/242 — Simplicity21 voice-tone-maker notes ("8,000개가 넘는 룰"), snippets only. [S]
