# Writing: Product Copy

Rules for the words an interface shows (labels, descriptions, helper text, tooltips, empty states, dialogs, toasts, status lines, error messages, landing and login pages), for pages published for users (a privacy policy, terms of use) and for the README that introduces the project. Toolkit-agnostic. Parts are adapted from `better-writing` in [jakubkrehel/skills](https://github.com/jakubkrehel/skills) (MIT); the rest comes from copy rewrites in shipped products.

Generated interfaces get copy wrong in four recurring ways, and a review should look for all four first:

1. **Filler.** Sentences that tell users what they already know or repeat what the title or status lamp already says.
2. **Internals on the screen.** The developer's vocabulary printed as if it were the user's: config key names, process names, registry paths, component names, state-machine terms.
3. **Raw errors.** An exception string, an HTTP body or an error code shown as the message, instead of text that says what happened and what to do.
4. **A persona.** The product written as someone: a friend who chats, comforts and asks; a salesperson who praises and defends the product; a writer who reaches for images. On product screens and in READMEs alike.

The fix in every case is to write from the user's side of the screen: what they see, what they get, what they should do next.

## Recon the Existing Voice

Before writing or reviewing, read the copy nearby. Note the product's terms, its register (for Korean, see Korean Register below), its capitalization and any style guide or string catalogue that serves as the reference. A local edit does not invent a new voice.

Keep terms consistent. If it is "Archive" in the menu, it is not "Move to storage" in the toast. If the product says "apps", no string says "processes".

A multi-step flow uses one word for each move. If one step advances with 다음, every step does; 계속 on the next step makes the user wonder whether that button does something else. The same holds for the word that enters the flow and the word that finishes it.

One action keeps one name on every screen that mentions it. A move taught as 구르기 in the tutorial is not 순간이동 in the next dialog and 회피 in the key list.

## Say What the User Gets, Not How It Works

A setting, option or button is named and described by its effect on the user, not by the mechanism behind it. The mechanism is true, and it is useless to someone who does not already know it.

| Before (mechanism) | After (effect) |
| --- | --- |
| Choose the gamma method used for alpha blending. | Choose how the brightness of letter edges is adjusted. |
| Configure subpixel order, filters, and per-channel tuning. | Reduce coloured edges and adjust text to suit your screen. |
| Use Windows font linking information to supply missing characters. | Use another font for characters missing from the chosen font. |
| Provide this device to ASIO applications | Use in ASIO apps |
| Hook child processes | Apply to apps opened by other apps |

- **A description says what changes and, when it helps, when to change it.** "Choose how fonts are read. Try the other option if a font displays incorrectly." The second sentence is what makes the setting usable. The description sits behind a disclosure control next to the setting, not printed under it (see Explanations Go on the Shelf).
- **Options get names, never numbers.** `Mode 0` to `Mode 6` becomes `Automatic`, `Sharp pixels, no smoothing`, `Natural spacing`, and so on. If you cannot name an option, the user cannot choose it.
- **A setting describes its ON state.** "Send read receipts", not "Don't send read receipts".
- **Standard platform phrases are not automatically right.** Pick the phrase that says what the action does on this screen. A Korean "실행 취소" for undo made users think of launching a program; "수정 취소" said what it does.
- **The label and its styling agree.** A play icon and a filled primary style mean "this starts something". A button that only designates or selects must not wear them, or users read it as a second start button.

## Keep Internals Off the Screen

Anything only the developer needs goes in the log, a details panel or the documentation, never in the main copy. Watch for:

- config and core setting names (`UseMapping`, `ClipBoxFix`), enum values, ids, JSON keys
- registry keys and paths (`HKCU Run`), file formats, manifest hashes, payloads
- process names, PIDs, bitness ("the 32-bit preview process"), injection, hooking, helper, broker, loader
- state-machine and verification vocabulary: transition, mutation, verified state, primary action, evidence, token, revision
- raw command lines and raw file contents echoed back as a summary
- build slugs and runtime names (`x64-avx2`, the name of the UI toolkit or language the app was ported from)

| Before | After |
| --- | --- |
| Stores the CacheMaxFaces core setting in the profile. | Set how many fonts can be kept ready for reuse. Higher values may use more memory. |
| Uses the per-user HKCU Run entry. Windows requests UAC approval only when system application is first prepared. | Open Control Center in the tray when you sign in to Windows. |
| The core files are present, but the 32-bit preview process has not started yet. | The preview is not ready. Choose Reconnect to try again. |
| Started process {pid} with MacLoader. | Opened the app with MacType (PID {pid}). |

- **Technical words the user knows and looks for stay.** Units (Hz, dB, ms), terms of the domain the user works in (BAR, UEFI, ASIO for an audio tool) and product names are content, not internals. The test is whether the reader of this screen uses the word themselves.
- **Display names are metadata; ids stay.** Rename what the user sees ("EQ APO XT (AVX2)" instead of "EqualizerAPO-XT x64-avx2") without touching the identifier underneath.

## Cut Filler

Every sentence must do work for the person reading it. Delete the ones that do not.

- **Do not say what is already shown.** If the card header names the unit, the body does not repeat the name as a label. A red lamp does not need the word "Rejected" beside it. Say each status once, in one place: the lamp or badge names the state, one line gives the cause.
- **A label and its value do not say the same thing.** A row labelled "한 레벨 더 올리면" with the value "배우면 Lv 1", under a header that already reads "아직 안 배웠어요", states one fact three times and still does not say what the skill does. Put the effect in the value ("피해 +20%"), or drop the row when it has nothing to add.
- **Do not print fake readouts.** Tick marks with no control pointing at them, counts and statistics the user cannot act on, and theoretical curves beside a measured one are decoration pretending to be information.
- **No obvious explanations.** "Click Save to save your changes" teaches nothing. Explain only what the reader could not guess.
- **Do not state what every app does.** Behaviour the reader already knows from every other program is not a feature and not a limit: "뒤로가기는 취소할 수 없지만 다시 앞으로 갈 수 있습니다", "Closing the window does not delete your files", "Settings take effect after you save them". Write only where this product departs from that expectation or where a common action costs the reader something here, as in "저장하지 않은 입력은 뒤로가기를 누르면 사라집니다". This holds on screens and in READMEs alike.
- **Turn state-machine prose into one instruction.**

| Before | After |
| --- | --- |
| Stop remains available; other mutations stay blocked. | You can still stop the service. |
| Service state is not ready for a primary action | Wait for the service |
| Wait for the current service transition to finish, then refresh. Control Center will not start another mutation from this state. | Wait for the current operation to finish, then refresh the status. |
| Restart required | Reopen apps to see changes |

## The Product Has No Persona

An interface is an instrument. Every line on it is a **label** that names something, an **instruction** that says what the reader does, a **fact** about what is true or what an action does, or a **result** that says what just happened. Language models write as someone, so generated copy gives the product a persona: a friend, a salesperson or a writer. The three are one bias with one test: ask who is speaking to whom. If the product is speaking to a friend, a customer or a reader of prose, rewrite the line as one of the four kinds.

A product's fiction is the exception: a game's characters may chat, joke and feel (see [game-write.md](game-write.md)). The chrome around it may not.

### Not a Friend

The product does not talk with the user, comfort them or befriend them. The reader has to work out who is talking, and in Korean the program sounds as if it were trying to make friends.

- **It is not a character.** It does not ask, tell, request, pick things out, keep things ready, wait or remember. Name what the user will see or what is now true. In Korean the benefactive endings (-아/어 주다, -아/어 드리다) and the doing-in-advance ending (-아/어 두다) on the program's actions mark a favour and give the voice away. What an action does is still stated: "고른 USB에 NvStrapsReBar 폴더를 저장합니다" is a fact about the button, "저장해 두었습니다" announces a favour. Endings have no agent either: "Ends in 01:47", not "Closes by itself" (see [interruptions.md](interruptions.md#say-when-it-ends-and-give-the-ending-no-agent)).
- **It has no feelings.** No "Don't worry", "Oops!", "함께해요", "걱정하지 마세요", greetings, thanks, welcome-backs, exclamation marks or emoji. Errors and destructive actions are plain. In Korean, 해요체 statements carry this voice too (see Korean Register).
- **It does not reassure or promise.** No "You're all set", "~하기만 하면 됩니다", "언제든 열 수 있습니다", and no promises about the next visit: "다음에 열면 이어서 진행합니다" becomes "다음 실행 때 이 단계부터 이어집니다". A fact the user needs stays as the fact.
- **It does not hold a dialogue.** A heading that asks ("BIOS 설정에 Re-Size BAR 항목이 있습니까?") answered by options that reply ("있습니다", "없습니다") is a conversation. Write the choice as an instruction and name the options as states: "Re-Size BAR 항목이 있는지 고르세요" with "Re-Size BAR 항목 있음" and "Above 4G Decoding만 있음". A result is stated, not reported back: "복사됨", not "복사했습니다".
- **It does not speak in the user's voice.** "내가 할 일" or "My steps" makes the reader stop and ask whether "I" is them or the program. Name the owner ("사용자가 할 일") or drop the pronoun ("준비물"). A checkbox the user signs as their own statement is the one place for the user's voice; in Korean write it as the statement, without a pronoun.

| Before | After |
| --- | --- |
| 내가 할 일 / 필요한 것 | 사용자가 할 일 / 준비물 |
| 누르면 다시 시작하기 전에 한 번 더 묻습니다. | 다시 시작 전에 확인 창이 열립니다. |
| 앱이 요청하는 것은 2번입니다. | BIOS 화면 진입에 1번, 설정 적용에 1번. |
| 이 메인보드에 맞는 방법을 앱이 골라 두었습니다. | 이 메인보드에 맞는 방법이 선택되어 있습니다. |
| You're all set! 🎉 | Setup complete |

### Not a Salesperson

The product does not praise, sell or defend itself. Sentimental taglines are the most recognisable mark of generated copy: every product that uses them sounds like every other one, and readers now take them as a sign that nobody wrote the page.

- **No slogans or verse.** An English slogan in capitals on a non-English page, verbless fragments set out like verse ("작은 시작." / "함께 넓혀가는 우주."), and features turned into poetic noun phrases ("시간과 함께 성장하는 기지", "어디서든 이어가는 항해") look deep and state no fact. A line that stops at a particle and leaves the reader to supply the verb ("객석의 빈자리를 시민과 작품을 잇는 기회로") is the same fragment.
- **The headline says what the thing is.** Readers of a cover line built on wordplay ("버려지는 문화의 빈자리, 이제는 당신의 한자리") asked what the page was about; the facts were three screens further down. Write the line a reader could repeat to someone else: what it is, who it is for, what it costs. Before keeping a pun, check the other meanings of its words: 한자리 is also a post in office.
- **No claims the reader cannot check.** Replace each adjective about the product ("powerful", "seamless", "effortless") with the fact that would justify it, or delete it. No "your journey" promises, and no caption that swears a screenshot is real ("실제 게임 화면"); a caption says what the picture shows. A promise about what the reader will feel or become is such a claim: "가격 부담을 덜고 새로운 취향을 발견합니다" becomes what the reader can do with the service, "추첨에 당첨되면 그 작품을 정가의 50%에 관람할 수 있습니다".
- **A figure proves the sentence it sits under.** A fall in total ticket sales printed under "관객은 인기작에 몰리고" shows a smaller market, not a concentrated one; the share of sales taken by the ten largest productions would show it. A figure that only shares the topic is decoration (see Cut Filler). Keep the tense and scope of the source as well: a closure announced for next year is not "문을 닫았습니다".
- **No costume on functional screens.** A login form titled "COMMANDER ACCESS" with a welcome-back line and "continue your pioneering" is a login form in costume. Login, settings, errors and store copy use plain names.
- **No defence.** Sentences about what the product will not do ("Control Center will not terminate a process owned by another session", "Complete profile contents are never logged", "this is not shown as normal system-wide application") answer questions nobody asked. If a limit matters to the user, state it as what they can do.
- **No disclaimer of a connection nobody assumed.** "이 프로젝트는 Linus Torvalds와 관련이 없습니다", "Not affiliated with or endorsed by X" and their variants are stock lines of generated copy, and readers are annoyed the moment they see one. Nobody takes source code published under MIT for the work of Linus Torvalds, so the sentence denies a claim that only it has raised. Delete it from READMEs, footers, about screens and store pages. Where the name matters, state the real relation: "Discord API를 사용하는 메시지 백업 도구", "based on X (MIT)". A product that readers could take for the official one, such as a client for someone else's service, says 비공식 once in the line that says what it is ("Discord 비공식 클라이언트"). Keep a full disclaimer only when the law, a licence or the trademark owner's terms require that statement, and do not assume that they do: find the clause first.
- **A policy page proves by its contents.** A privacy policy that opens with "게임은 무료 테스트이고 광고·결제가 없으며, 이름·이메일·전화번호 같은 연락처는 받지 않습니다" is the same defence: it reassures before it informs, and it draws the eye away from what the table below does list (IP addresses, chat). The table of collected items already shows what is absent from it. Keep a negative only where the law asks for the statement (which cookies are set) or where it changes what the reader does: "연락처를 받지 않아 비밀번호를 잃어버리면 찾기 어렵습니다. 다른 사이트와 다른 비밀번호를 쓰세요."

These rewrites only rearrange facts the original already states; use the product's real ones.

| Before | After |
| --- | --- |
| A SHARED UNIVERSE. YOUR OWN JOURNEY. / 작은 시작. 함께 넓혀가는 우주. | (delete) |
| 실제 종합 관제 화면: 자원 생산, 시설 건설, 주변 성계와 함대 편성 | 종합 관제 화면. 자원 생산, 시설 건설, 함대 편성을 한 화면에서 할 수 있습니다. |
| COMMANDER ACCESS / 다시 오신 것을 환영합니다 / 계정에 로그인하고 개척을 이어가세요. | 로그인 (title, fields, a 로그인 button, nothing else) |
| 버려지는 문화의 빈자리, 이제는 당신의 한자리 / 객석의 빈자리를 시민과 작품을 잇는 기회로 | 공연, 전시, 영화의 빈 객석을 정가의 50%에 추첨으로 배정합니다. |
| 게임은 무료 테스트이고 광고·결제가 없으며, 이름·이메일·전화번호 같은 연락처는 받지 않습니다. (the first paragraph of a privacy policy) | (delete; the table of collected items follows) |
| 이 프로젝트는 Linus Torvalds 및 Linux Foundation과 관련이 없습니다. (the end of the README of an MIT-licensed tool) | (delete) |

### Not a Writer

Product copy is not prose. A verb that carries an image or a feeling ("담습니다", "NvStrapsReBar가 남긴 상태", "드라이버가 알려 준 크기") makes a functional line read like an essay. Use the verb of the operation (저장, 기록, 표시, 보고, 읽기), keep sentences short and declarative, and give a status a noun phrase.

| Before | After |
| --- | --- |
| 설치용 파일과 복구용 원본을 함께 담습니다 | 설치용 파일과 복구용 원본 저장 |
| NVIDIA 드라이버가 알려 준 BAR 크기 | NVIDIA 드라이버가 보고한 BAR 크기 |

## Errors Are Instructions

An error message says what happened in the user's terms and what to do next, next to the thing that failed. The raw error goes to the log.

| Before | After |
| --- | --- |
| `Error: EACCES: permission denied, open 'C:\...\config.json'` | Could not save settings. Close other apps using this file and try again. |
| That password is too short | Choose a password with at least 8 characters |
| Oops! Something went wrong. | Unable to save. Check your connection and try again. |
| MacTray.exe does not match the verified installation path. | MacTray.exe is running from an unexpected location. Check it in Task Manager and close it yourself, then check again. |

- **Never render an exception, `error.message`, an HTTP body, an error code or a stack trace as the message.** Map each failure you can identify to a written, localized message (coded errors with catalogue entries). Keep the raw text reachable through a details disclosure, a copy button or the log, for the bug report.
- **But the real reason must reach the screen.** Swallowing a specific failure into "Something went wrong", or dropping it so the screen waits forever, is the opposite mistake. If the system told you why, tell the user in their terms.
- **Name the right failure and send the user the right way.** A failure in the phone's own connection must not tell the user to check the PC app. A failure after a successful open must not be labelled a refusal.
- **Phrase fixes positively and early.** "Use only letters", not "Don't use numbers or symbols", shown before the mistake when possible. When the same error keeps firing, change the interaction rather than the wording.
- **Check an entry once the user has finished it.** Validate when they submit (GOV.UK waits for this) or when they leave a field they filled in (NN/g's inline check), never on the first keystroke: an error that appears mid-word faults them for something they have not finished typing. Feedback while typing is for helpers that guide the entry, such as a password strength meter or a character count. Keep what they typed, and show the message next to the field.
- **Status must be honest.** Do not show "connected" during a grace period when the connection is gone; show "reconnecting". Do not flash "unknown" because one read was missed; keep the last known value briefly and say when it is stale.

## When the App Acts, Say So

When the app does something on the user's behalf (applies a default, starts a service, changes a file), disclose it three times: before the click, in a success message that names what happened, and in a specific message if it fails. Do not replace disclosure with refusal or with an extra modal. Disclosure states the action as a fact, never as a favour (see Not a Friend).

- **Prefer undo to a confirmation.** An action that can be undone runs at once, even a destructive one, and its result offers undo, named for what it undoes (`Undo delete`). An action that cannot be undone once it is committed, such as sending or paying, either waits a few seconds behind an undo before it commits (Gmail's Undo Send) or asks first. Confirmations shown often teach people to click through them without reading: if one answer is chosen almost every time (the Windows guidelines' example is 98 percent), remove the dialog. Never make the destructive button the default.
- **A confirmation is one dialog with one factual line about the consequence.** No "I understand" checkboxes, no essays to acknowledge, no disabled navigation behind a lock banner.
- **The title names the action and the buttons repeat it.** "Delete this project" offers `Delete project` and `Cancel`, never a bare `Yes` and `No`, which make the dialog a question and the buttons replies.
- **Respect a refusal.** Ask for elevation or permission once; if the user declines, say what is unavailable and how to get it later, and stop asking.

## Do It Here, or Link Straight There

Text that sends the user somewhere else to finish the job is a patch over a missing control. Before writing directions, give the screen the control.

- **If the action can happen on this screen, put it here.** A notice that a feature is off carries the switch that turns it on. An error caused by a setting carries a button that changes it.
- **If it belongs on another screen, link straight to it.** The link opens that screen at the control itself, not at the top of a long page.
- **Directions are the last resort,** for places the product cannot reach: another program, the BIOS, an operating-system setting with no deep link. Then give the steps in order, in the words that place shows on its own screen.

| Before (directions) | After (the control) |
| --- | --- |
| 알림 꺼짐. 설정 > 알림에서 켜세요. | 알림 꺼짐, with an `알림 켜기` button beside it |
| To change the output device, go to Settings > Audio > Output. | The output device picker, on this screen |
| 새 버전을 받으려면 정보 탭에서 업데이트 확인을 누르세요. | An `업데이트 확인` button where the version is shown |

Inside a game's fiction, finding the way can be the puzzle itself (see [game-write.md](game-write.md#clues-in-the-world-not-hint-ladders)). The chrome around it still follows this section.

## Explanations Go on the Shelf

A screen is made of controls, their labels and their state. An explanation of what a control does or when to change it is reference material, and reference material is shelved: it sits behind a disclosure control (an info button that opens a popover, or an expander under the item), closed until the reader opens it. Printed under every setting, explanations spill across the screen, push the controls apart and turn a settings page into prose that everyone has to read past, while the few readers who need a given note are served just as well one click away.

- **The label carries the effect.** A label that says what the setting does (see Say What the User Gets) leaves most readers nothing to look up.
- **The shelf is next to the item.** The info button sits beside the label it explains, or the expander directly under it. Not a help page elsewhere, and not a note that is always open.
- **Shelved text follows the same rules.** It says what changes and when to change it, in the user's terms, with no persona and no selling.
- **What the reader needs in order to act stays on the screen.** A confirmation's consequence line, an error with its fix, a warning before an action that cannot be undone, and help that applies to the current state (see Short, Conditional Help) are not reference material.
- **Usefulness does not keep a note on the screen.** Almost any line can be defended as useful. 뒤로가기는 OpenAI 서버에 전송되지 않습니다 is true, and someone will argue that it reassures the reader about privacy, but nobody asked, and a few useful lines under each control add up to fine print laid out beneath the form like the terms of an insurance policy. The test is the one above: does the reader need it to act on this screen now? Anything else goes on the shelf however useful it is, and a line that answers no question is deleted (see Not a Salesperson).

| Before | After |
| --- | --- |
| A `게임 그래픽 가속` switch with this printed under it at all times: 게임에서 그래픽 카드를 사용해 더 빠른 게임을 즐기기 위한 옵션입니다. 화면이 정상적으로 표시되지 않을 경우에만 Off로 설정하십시오. | The `게임 그래픽 가속` switch with an info button beside it, which opens: 게임 화면 처리에 그래픽 카드를 씁니다. 화면이 제대로 표시되지 않으면 끄세요. |

The shelved note is rewritten as well: "더 빠른 게임을 즐기기 위한" sells the setting (see Not a Salesperson), and "Off" leaves an English word on a Korean screen (see Every Language, Fully).

## Short, Conditional Help

- **A tooltip or a shelved note gives the item's name and what choosing it does,** in one or two sentences, with the trade-off in plain words: "Removing the buffer reduces latency, but sound may play without EQ."
- **Show help and dependent options only when they apply.** A firewall paragraph appears only when the device is actually disconnected; a sub-option appears only when its parent is on (hidden, not merely disabled).
- **Empty states point forward:** what this place is, how to fill it, one action. But when the view's own state already says why it is empty, do not add a hint that restates it.
- **Placeholders are examples, not labels.** Every field keeps a visible label.

## Keys and Shortcuts

- **A key name comes from the binding, not from the string.** Where keys can be rebound, or the same screen also runs on touch, a letter typed into a sentence goes stale. One game still said "펫 창은 P야" after the pet window moved to L and P opened the party window. Fill the key in from the current binding, and on touch name the on-screen control instead. A stale key name sends the reader the wrong way, so it is `HIGH`.
- **Every key list is rendered from the bindings.** Two lists on consecutive screens that disagree (Space for 말 걸기 and 줍기 in one, X in the next) come from typing the list twice.
- **A shortcut is taught where it is used.** Show the key on the control it triggers, as a hint on the button or in its tooltip ("가방 (I)"), and teach a control at the moment the reader first needs it. A table of every key shown on first run, 24 rows under "처음 오셨다면 한 번 훑어보세요", asks the reader to memorise what they cannot use yet. The full list is reference material and lives in settings (see Explanations Go on the Shelf).
- **A key with two jobs states the condition on the row.** "Space 순간이동" and "Space 말 걸기" in one list need the condition: "가까이 있으면 말 걸기".

## Every Language, Fully

- **Every locale gets every string.** A Korean screen with an English lump in the middle ("Peaking" as a card title, `PK`/`DEV` badges) is untranslated, not "technical". Units and product names are the deliberate exceptions.
- **Plain words in every language.** Prefer the word a non-expert uses ("프리앰프" over the dictionary term "전치 증폭"); keep the domain's own tokens intact.
- **Never build a sentence from fragments around a variable.** Use a full templated string with proper plural forms, because word order changes per language.
- **Text must fit without shrinking.** When a string does not fit, rewrite it shorter or give it room; do not drop the font size (see [typography.md](typography.md)) and do not add `nowrap` or fixed widths to shared components, because the longest locale will overflow them.
- **If the product ships a subset font, new copy must fit the subset.** Reword rather than silently falling back to another font.

## One Middle Dot, Two Items

On a tool's screen a middle dot (·) may join two short facts about one thing where a line break would waste room, such as a device row's kind and plug-in format: `external device · VST 3`. That is all it does there. It is not a list separator and not a stand-in for layout. Generated interfaces string fields and list items into dotted rows, and every dot makes the reader work out where one item ends and the next begins. Korean makes this worse: the orthography still lists the middle dot, but everyday writing joins words with a particle, a comma, a hyphen or nothing at all (`대한민국과 미얀마`, `철수, 영희`, `한국-미얀마 관계`, `한미 관계`), and the dot survives mainly in official documents. Korean readers are not used to it, so a run of dots on a Korean screen is tiring to read.

- **One dot per line, joining two items.** A second dot turns the line into a row of fields. Give each field its own place: a label, a second line, a column.
- **Never list with it.** Channels, tags, formats and steps are lists. Separate them with commas, or give each item its own element (a chip, a row, a bullet).
- **It does not replace layout.** Spacing, alignment, dividers and separate fields tell facts apart; a dot does not stand in for them.
- **Type the punctuation mark, U+00B7.** Korean documents often use the Hangul letter araea ㆍ (U+318D) in its place. It is a different character, so search and string comparison miss it, and some fonts draw it as a brush stroke.

| Before | After |
| --- | --- |
| 스피커: L · R · C · LFE · SL · SR | 스피커: L, R, C, LFE, SL, SR, or one chip per channel |
| 장치 3개 · 마지막 확인 10:42 · 정상 | 정상 in the status lamp; 장치 3개 and 마지막 확인 10:42 as two fields |
| external device · VST 3 | Unchanged: two facts about one device |

Inside a game's fiction the parts of a line are joined with words instead (see [game-write.md](game-write.md#join-with-words-not-middle-dots)).

## Korean Register

- **Sentences use 합니다체; status lines, empty states, short results and labels use noun phrases.** 해요체 statements are the friend's voice (see Not a Friend). One app rewrote its whole catalogue this way: "기다리는 요청이 없어요" became "승인 요청 없음", and "받은 요청을 확인하고 있어요" became "받은 요청을 확인 중입니다". This is the register of Microsoft's [Korean Localization Style Guide](https://download.microsoft.com/download/5/b/6/5b62389f-4e3b-4c77-bc18-94efba2fa7bb/kor-kor-StyleGuide.pdf), which puts error messages in ~니다. Consumer apps such as Toss write every line in 해요체, but Toss's first UX writer described the switch as a branding move that barely changed the metrics, so it is no usability reason to follow them.
- **Buttons and menu items take no sentence ending; buttons, menu items, titles and labels take no full stop.** "저장", "다시 연결", "서비스 시작", never "저장해요", and never "저장." with a full stop.
- **Instructions end in -십시오 or -세요, whichever fits the product's overall tone.** "다시 연결을 눌러 재시도하십시오." or "다시 연결을 눌러 재시도하세요." -세요 can feel too familiar in a formal product, and -십시오 too stiff in a casual one; pick one and use it on every screen. -세요 is the one 해요체 form that pairs with 합니다체 statements, so do not let it spread to statements ("확인했어요"). Microsoft's guide picks -세요 for its products and keeps -십시오 for licence and legal text.
- **A dialog is closed with 닫기.** 취소 on a button that only dismisses a dialog reads as cancelling the work the reader is doing, which is why Toss standardised its dismiss button as 닫기. Keep 취소 for stopping something under way (다운로드 취소) and for reversing what was just done (수정 취소). When closing would throw away what the reader entered, the button says so (저장하지 않고 닫기). On a confirmation the other button names the action: `프로젝트 삭제` and `닫기`.
- **Counts in interface text are written in Arabic numerals.** `파일 3개`, `2단계 중 1단계`, not `파일 세 개`; Daangn's SEED writing guide gives the same rule ([SEED](https://seed-design.io/foundations/writing)). How many times something happens takes 회 or words (`2회`, `한 번 더`), because `2번` reads as item number 2, and ordinals keep 첫 (`첫 번째`). Fixed expressions keep their words (하나씩). Inside a game's fiction, an age or a number someone says follows the character's voice (`열일곱 살`, see [game-write.md](game-write.md)); counts of items, money and stats stay numerals.
- **The polite ending is honour enough.** Stacked honorifics make a sentence long and servile. -시- goes on the last verb at most and never on a thing (파일이 준비되셨습니다), and the reader gets no 께, 께서, 계시다 or 여쭈다. Toss drops 께, 계시다 and 여쭈다 from its own 해요체 as well, writing 에게, 있다 and 확인하다 or 묻다 instead.
- **Speaking to the reader instead of narrating their steps** ("승리하려면 이 치트키를 입력합니다" is narration) is a Korean writing rule, kept with the translationese rules in the 체계적 추론자 v4 style of [115dkk/good-korean-claude](https://github.com/115dkk/good-korean-claude). Help text, dialogs and READMEs follow it.
- **The only exception is a deliberate character voice,** such as a game's in-world dialogue. Settings, errors and confirmations around it still use 합니다체. See [game-write.md](game-write.md) for how system text and character monologue divide the work.
- **READMEs and documentation use either the plain written style (-다) or 합니다체,** one of them for the whole document, never 해요체.

## READMEs Are Documents, Not Advertisements

A README has two readers: someone deciding whether to use the project, and someone who wants to build or change it. Neither is a customer to be sold to. Give them, in roughly this order, what the project is in one or two plain sentences, what it needs (platform, versions, accounts), how to install it, how to use it, what it does not do yet and its known problems, how to build and test it, and the licence.

- **No salesperson here either** (see Not a Salesperson). No bold tagline, no adjectives about the project itself ("powerful", "blazing fast", "elegant", "the easy way"), no manifesto on why the design is clever, no borrowing credibility by naming who else uses a licence or a technique, no scarcity ("first come, first served", "five spots"). A small project written like a famous product's launch page looks foolish. Plain facts read as confidence.
- **Explain the design only as far as the reader needs it to use the project.** "Each thread has four fields: focus, decisions, evidence, notes" is useful. A paragraph on why this is the right way to think about work is not.
- **State limits plainly.** Unsupported platforms, missing features, known bugs. A README that says where the project stops is the one readers trust. A limit here is where this project stops, not behaviour every program shares (see Cut Filler).
- **A README in another language is written in that language, not transliterated from English.** A Korean README that follows the English one sentence by sentence comes out as predicate-less fragments, English-style dash and colon lists, a space between an English word and its particle (`Claude Code 나` for `Claude Code나`), literal metaphors, and "not A but B" contrasts nobody asked for. Write each language natively. If the owner keeps a writing guide for that language, such as a guide against translationese, it applies to the README in full.
- **One register for the whole document** (see Korean Register above for Korean).

## Before You Finish

| Pattern to search for | What to do |
| --- | --- |
| A description containing a config key or "Stores the ... setting" | Rewrite as the effect on the user |
| Option labels `Mode 1`, `Level 2`, `Option A` | Name each option by what it does |
| Strings containing process, PID, registry, HKCU, inject, hook, payload, manifest, helper, broker, verified, mutation, transition | Move to the log or details, or rewrite in the user's terms |
| `error.message`, `String(err)`, `e.what()`, `QString::fromStdString(ex...)` reaching a label or toast | Map to a written message; keep the raw text in details or the log |
| "Something went wrong" with nothing after it | State the cause and the next action |
| A body label repeating the header, a word repeating the lamp | Say it once |
| A row whose value restates its label or the state shown above it ("한 레벨 더 올리면" / "배우면 Lv 1") | The effect as the value, or no row (Cut Filler) |
| A sentence about behaviour every program shares (going back, closing a window, saving, undoing) | Delete it; keep it only where this product departs from the expectation or the action costs the reader something (Cut Filler) |
| A paragraph printed under a setting or option to explain it, visible at all times | Let the label carry the effect; move the explanation behind an info button or expander beside the item (Explanations Go on the Shelf) |
| An English word inside a non-English screen that is not a unit or a name | Translate it |
| Two words for one concept across screens | Pick one |
| More than one middle dot (·) in a line, a dot between the items of a list, or the Hangul letter ㆍ standing in for one | One dot joining two items; commas or separate elements for a list; U+00B7 (One Middle Dot, Two Items) |
| One move named differently across the steps of a flow (다음 / 계속 / 진행, Next / Continue), or one action named differently across the tutorial, a dialog and the key list | One word per move, on every step and every screen |
| A key or button name typed into a sentence or label ("K를 누르면", "펫 창(P)") where keys can be rebound or the screen also runs on touch | Fill the key in from the current binding; on touch name the on-screen control (Keys and Shortcuts) |
| A table of every shortcut shown on first run; two key lists that disagree | A key hint on each control, each control taught when first needed, the full list in settings; every list rendered from the bindings (Keys and Shortcuts) |
| Directions to another screen or menu ("설정 > 알림에서", "Go to Settings > ...") | Put the control here or link straight to it; keep directions for places the product cannot reach (Do It Here, or Link Straight There); inside a game's fiction see game-write.md |
| The program asking, telling, requesting, picking out, keeping ready or waiting; Korean -아/어 주다, -아/어 드리다, -아/어 두다 on its actions | Name what appears or what is now true (Not a Friend) |
| "Don't worry", "Oops", "You're all set", "함께해요", "~하기만 하면 됩니다", "언제든", exclamation marks, emoji, promises about the next visit | Delete, or state the fact (Not a Friend) |
| A question heading answered by 있습니다 / 없습니다 or Yes / No; 내, 나, "my", "I" in labels outside a signed attestation | An instruction with options named as states; name the owner (Not a Friend) |
| Slogans, verse-like taglines, a line that stops at a particle (~기회로, ~세상으로), a headline that is wordplay, adjectives about the product, "your journey", a promise about what the reader will feel or become (~을 발견합니다, ~이 달라집니다), captions calling a screenshot real, theme words on chrome, a README that sells the project | Say what the product is and what the user does in it; a README keeps what it is, requirements, install, use, limits, build, licence (Not a Salesperson) |
| A figure beside a claim | Check that it proves that claim, and that its tense and scope match the source (Not a Salesperson) |
| "will not", "never", "remains blocked", "is not shown as" about the product; a policy page or README that opens with what the product does not collect, charge or show (~는 받지 않습니다, ~가 없으며) | Delete, or turn into what the user can do; keep a negative the law asks for or one that changes what the reader does (Not a Salesperson) |
| "Not affiliated with", "not endorsed by", "~와 관련이 없습니다", "~와 무관합니다", "~의 공식 제품이 아닙니다" | Delete; name the real relation if there is one, or put 비공식 in the line that says what the product is; keep it in full only where a clause you have found requires it (Not a Salesperson) |
| Verbs that carry an image or a feeling (담다, 남기다, 알려 주다) | The verb of the operation (Not a Writer) |
| A confirmation dialog before a routine or undoable action; the destructive button as the default | Run an undoable action and offer undo; one that cannot be undone waits behind an undo or asks first; no default on the destructive button (When the App Acts, Say So) |
| An error shown while the user is still typing | Check on submit or when the field is left; live feedback only for helpers such as a strength meter or a character count (Errors Are Instructions) |
| A note kept on the screen because it is useful or reassuring | Shelve it unless the reader needs it to act now; delete it if it answers no question (Explanations Go on the Shelf) |
| 취소 on a button that only closes a dialog; 께, 께서, 계시다, 여쭈다, or -시- on several verbs or on a thing; a full stop on a button, title or label | 닫기; the polite ending alone; no full stop (Korean Register) |
| A count spelled out in Korean words in interface text (세 개, 두 건) | Arabic numerals (3개, 2건); repeats in 회 or words, 첫 stays, and a game character's age or spoken number may stay in words (Korean Register) |
| Korean statements ending in -어요, -아요 or -해요 outside character dialogue | 합니다체 for sentences, noun phrases for status and labels |
## Reporting

- **Severity.** `HIGH`: the copy misleads, hides how to recover from an error, shows a raw error or internal detail where the user must decide something, or sends the user the wrong way. `MEDIUM`: filler, a persona (friend, salesperson or writer) on a screen or in a README, inconsistent terms or register, mechanism-first descriptions, explanations printed on the screen instead of shelved, untranslated fragments. `LOW`: isolated wording polish.
- **Verification.** Source is enough: check every label against the action it triggers, every error path for a written message and a stated fix, every description against the question "would the user who needs this setting understand it", and terms against the copy around them. When the product has a string catalogue, check every locale, not only the one you wrote in.
- **Format.** Use the review format in [SKILL.md](SKILL.md), grouped by the rule each finding breaks, with the catalogue key or `path:line` as the location and the before and after text in the row.
