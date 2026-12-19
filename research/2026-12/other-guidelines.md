# Research: UX guidance from other organisations vs make-interfaces-feel-better

Collected 2026-12-19. Quotes are copied from the raw page text returned by perplexity_fetch (not from summaries). Labels: **gap** (useful, not in the skill), **conflict** (contradicts the skill), **covered** (already in the skill; listed only where it adds evidence or nuance).

Quote check: a script matched every quoted fragment against the saved source texts. The only unmatched fragments are from pages read inline but not saved to disk (GOV.UK Error message and Check answers page 2; Material 2 Dialogs and Snackbars), one editorial insertion in square brackets, and the KFTC type list (a search snippet, labelled as such in D2).

Skill files checked for coverage: SKILL.md, write.md, interruptions.md, animations.md (Motion Restraint), surfaces.md (Minimum Hit Area), color.md (Fill One Action per View).

---

## GOV.UK

### G1. Validate on submit, not on blur or while typing
- Source: GOV.UK Design System, "Recover from validation errors"
- URL: https://design-system.service.gov.uk/patterns/validation/
- Quote: "Do not validate when the user moves away from a field. Wait until they try to move to the next part of the service - usually by clicking the ‘continue’ or ‘submit’ button at the bottom of the page." / "Generally speaking, avoid validating the information in a field before the user has finished entering it. This sort of validation can cause problems - especially for users who type more slowly." Exception: "the Character count component shows users an error message when they go over the character limit."
- Rule: errors appear after the user tries to continue. No blur validation, no as-you-type validation, except where typing on would waste effort (character limit).
- When: forms in public, infrequent-use services (web, mobile). Less clear-cut for pro tools with live-validated fields (e.g. a port-number box) where NN/g's inline validation applies (see N4).
- Label: **gap / partial tension**. write.md "Errors Are Instructions" says "Phrase fixes positively and early ... shown before the mistake when possible". "Before the mistake" is about hint text (compatible); but the skill has no rule on *when* an error appears. Worth a sentence: constraints as hint text up front, the error itself on submit (or on blur only after the field is complete, per NN/g).

### G2. On a failed submit: keep the input, error summary at top with focus moved to it, message beside each field
- Source: GOV.UK Design System, validation pattern + Error message component
- URLs: https://design-system.service.gov.uk/patterns/validation/ ; https://design-system.service.gov.uk/components/error-message/
- Quote: "show them the page again, with the form fields as the user filled them in" / "show an Error summary component at the top of the page, and move keyboard focus to it" / "show Error message components next to fields with errors" / "Do not clear any form fields when showing the Error message component. Keep both passing and failing answers."
- Rule: never clear the form on error; summarise all errors at the top (links to fields), focus the summary, repeat the same message beside each field.
- When: any multi-field form, web or desktop. High value for long forms and settings dialogs that validate on Apply.
- Label: **gap** (the skill says "next to the thing that failed" but not keep-input, summary, focus).

### G3. Error message wording: echo the label; no "please", "sorry", "invalid", "oops", "forbidden"; specific per failure
- Source: GOV.UK Design System, Error message component
- URL: https://design-system.service.gov.uk/components/error-message/
- Quote: "Error messages should directly include language from the question or fieldset label." / "Do not use: ... words like ‘forbidden’, ‘illegal’, ‘you forgot’ and ‘prohibited’ ... ‘please’ because it implies a choice ... ‘sorry’ because it does not help fix the problem ... ‘valid’ and ‘invalid’ because they do not add anything to the message ... humourous, informal language like ‘oops’" / "Avoid messages like: ‘An error occurred’ ... ‘This field is required’" / "use an instruction for empty fields like ‘Enter your name’, but a description like ‘Name must be 35 characters or less’ for entries that are too long."
- Rule: the error reuses the field's label words; one message per failure type (empty / too long / wrong format); bans "please", "sorry", "invalid", "required".
- When: all products, all platforms.
- Label: **mostly covered** (write.md bans "Oops", says what happened + what to do). **Gap** details: echo the label's words; ban "invalid"/"required"/"please"/"sorry"; one message per failure kind; instruction for empty, description for limits. The "please implies a choice" argument is a useful addition to the no-persona rule.

### G4. Errors about eligibility or service faults are pages, not field errors
- Source: GOV.UK Design System, Error message component
- URL: https://design-system.service.gov.uk/components/error-message/
- Quote: "Do not use error messages to tell a user that they are not eligible or do not have permission to do something. Or to tell them about a lack of capacity or other problem the user cannot fix - because the problem is with the service rather than with the information the user has provided."
- Rule: field errors are only for input the user can fix; a fault on the product's side gets its own state/screen with what to do next.
- When: web services and apps with server-side failures.
- Label: **gap** (partially implied by "Name the right failure").

### G5. One thing per page (start there, merge only on evidence)
- Source: GOV.UK Service Manual, "Structuring forms"
- URL: https://www.gov.uk/service-manual/design/form-structure
- Quote: "Start by splitting the form across multiple pages with each page containing just one thing, for example: one piece of information you’re telling a user / one decision they have to make / one question they have to answer" / "User research will tell you when you can merge pages together. For example, if you’re designing an internal service for government users who need to repeat and switch between tasks quickly."
- Rule: unfamiliar, infrequent flows split one question per screen; expert/repeat-use tools may merge.
- When: consumer, low-frequency, mobile-heavy flows (onboarding, sign-up, payments, setup wizards). Explicitly *not* for repeat-use internal tools.
- Label: **gap** (the skill has no flow-structure rule). Note the frequency condition is in the source itself.

### G6. Check answers before submit, with Change links that return to the summary
- Source: GOV.UK Design System, Check answers pattern
- URL: https://design-system.service.gov.uk/patterns/check-answers/
- Quote: "Let users check their answers before submitting information to a service." / "When they’ve finished, the ‘Continue’ button should return them to the check answers page. They should not need to go through the rest of the transaction again." / "make sure the ‘submit’ button clearly shows the action it performs – for example, ‘Change your tax details’ or ‘Send your claim form’" / "let users know that they’ve skipped it without giving an answer by showing their response as ‘Not provided’."
- Rule: multi-step submission ends on a review page; each section has a Change link; editing returns to the review page; submit button names the action.
- When: multi-step, consequential, infrequent submissions (payments, applications, installs with many options). Overkill for a single setting.
- Label: **gap** (button naming covered).

### G7. Primary button aligned to the left edge of the form; one default button per page
- Source: GOV.UK Design System, Button component
- URL: https://design-system.service.gov.uk/components/button/
- Quote: "Align the primary action button to the left edge of your form." / "Avoid using multiple default buttons on a single page. Having more than one main call to action reduces their impact, and makes it harder for users to know what to do next."
- Rule: in a single-column web form, the submit button sits under the fields on the left edge, where the eye already is.
- When: web, single-column forms, read top-to-bottom. Contrasts with platform dialogs (Apple/Windows/Material put dialog buttons trailing/right). Directly relevant to the pending "don't push things to the right" rule: GOV.UK is a primary source that forms keep the action on the reading edge.
- Label: **gap** (one-primary is covered in color.md; alignment is not).

### G8. Avoid disabled buttons
- Source: GOV.UK Design System, Button component
- URL: https://design-system.service.gov.uk/components/button/
- Quote: "Disabled buttons have poor contrast and can confuse some users, so avoid them if possible." / "Only use disabled buttons if research shows it makes the user interface easier to understand."
- Rule: leave the submit button enabled and explain what is missing on press, rather than greying it out with no reason.
- When: web forms; also desktop settings. A disabled control with no stated reason is a common generated-UI pattern.
- Label: **gap** (write.md only says dependent sub-options are hidden, not disabled).


### G9. Help most users need stays visible as hint text; only help "some users" need goes behind a disclosure
- Source: GOV.UK Design System, Text input (hint text) and Details component
- URLs: https://design-system.service.gov.uk/components/text-input/ ; https://design-system.service.gov.uk/components/details/
- Quote: "Use hint text for help that’s relevant to the majority of users, like how their information will be used, or where to find it." / "Keep hint text to a single short sentence, without any full stops." / "Do not use links in hint text." / "Do not use placeholder text in place of a label, or for hints or examples" / Details: "Use the details component to make a page easier to scan when it contains information that only some users will need." / "Do not use the details component to hide information that the majority of your users will need." / "There is evidence that some users avoid clicking the link to show more details, as they think it will take them away from the page."
- Related: Apple HIG Writing: "Keep settings labels clear and simple. ... If the setting label isn't enough, add an explanation. Describe what it does when turned on" (its Handwashing Timer example shows the description under the setting).
- Rule: split help by audience, not by type: a one-line hint most people need is printed; reference text few people need is disclosed. Disclosure controls are skipped by some users.
- When: forms and settings on web and desktop; strongest for public, infrequent-use services.
- Label: **conflict (partial)** with write.md "Explanations Go on the Shelf", which shelves every explanation of what a control does. The skill already keeps state-relevant help on screen; GOV.UK adds a majority test and evidence that hidden help is under-used. Suggest: a short hint that most users need may stay visible (one sentence, no links); longer or minority explanations go on the shelf.

---

## Nielsen Norman Group

### N1. Response-time limits: 0.1 s / 1 s / 10 s, and what each needs
- Source: NN/g, Jakob Nielsen, "Response Times: The 3 Important Limits" (1993, updated 2024)
- URL: https://www.nngroup.com/articles/response-times-3-important-limits/
- Quote: "0.1 second: Limit for users feeling that they are directly manipulating objects in the UI." / "For delays of more than 1 second, indicate to the user that the computer is working on the problem" / "Anything slower than 10 seconds needs a percent-done indicator as well as a clearly signposted way for the user to interrupt the operation."
- Rule: feedback within 0.1 s; a busy indicator past ~1 s; past 10 s a percent-done bar **and a cancel**.
- When: all platforms. The 10 s "cancel" part matters most for desktop tools doing long jobs (scans, installs, exports).
- Label: **gap** (the skill has no loading/latency section; interruptions.md covers countdown wording only).

### N2. Choose the loading indicator by expected duration; nothing under 1 s; skeleton only for full-page loads
- Source: NN/g, "Progress Indicators Make a Slow System Less Insufferable" and "Skeleton Screens 101"
- URLs: https://www.nngroup.com/articles/progress-indicators/ ; https://www.nngroup.com/articles/skeleton-screens/
- Quote: "Use a progress indicator for any action that takes longer than about 1.0 second." / "This indicator [looped animation] should be reserved for actions that take between 2-10 seconds. For anything that takes less than 1 second to load, it is distracting to use a looped animation" / "we don’t recommend looped animation for actions that take longer than 10 seconds" / "If a page takes less than 1 second to load, skeleton screens or spinners aren’t necessary ... the quick flashing page can cause users to feel like they can’t keep up." / "Skeleton screens are used to indicate progress only when the process that the system is performing is a full-page load. Whenever some other process (e.g., download, upload, convert a file) is involved, it does not make sense" / "One variation that we do not recommend is a skeleton screen that displays only the frame of the application without a content wireframe."
- Also: "Always give some type of immediate feedback. ... Without any visual change from the system, most users will assume the action was not registered and they will try again."
- Rule: <1 s nothing (avoid flashing spinners: delay showing them); 2–10 s spinner (module) or skeleton (whole page); >10 s determinate progress with estimate; never a skeleton for an upload/convert job; never a frame-only skeleton.
- When: all platforms; web and mobile for skeletons; desktop jobs for progress bars.
- Label: **gap**. Pairs with Motion Restraint (a flashing spinner on a fast action is unnecessary motion).

### N3. Confirmation dialogs only for serious, irreversible actions; prefer undo; no default on the dangerous button
- Source: NN/g, "Confirmation Dialogs Can Prevent User Errors — If Not Overused"
- URL: https://www.nngroup.com/articles/confirmation-dialog/
- Quote: "Do not use confirmation dialogs for routine actions . Like in Aesop’s fable, if you cry wolf too many times, people will stop paying attention to the question" / "consider a confirmation dialog before actions that cannot be undone. (Though as mentioned, do try your best to offer undo" / "Instead of Yes/No answers, provide response options that summarize what will happen ... Delete file and Keep file." / "Avoid giving confirmation dialogs a default Yes answer. ... it’s probably best not to have a default answer at all." / "For particularly dangerous operations, require a nonstandard action from the user to confirm ... type a word into a box ... reserved for the most dangerous and rare actions" / "a banking site might be personalized to only require confirmation for online payments that are at least twice the amount of each user’s normal range"
- Rule: undo first; confirm only what cannot be undone and matters; name the object ("these 2 items" is not specific); no default on the destructive button; type-to-confirm only for the rarest, gravest actions; confirmation threshold can depend on the user's normal behaviour.
- When: all platforms. Frequency is the axis: routine actions get undo, rare/irreversible ones get a dialog.
- Label: Yes/No ban **covered** (write.md). **Gap**: undo-over-confirm, no-default-on-destructive, specificity (name the item/count), type-to-confirm tier. Matches interruptions.md "Warnings Are Spent by Repetition" in spirit.

### N4. Inline validation after the field is complete (never while the user is still typing), except helpers like password strength
- Source: NN/g, "10 Design Guidelines for Reporting Errors in Forms"
- URL: https://www.nngroup.com/articles/errors-forms-design-guidelines/
- Quote: "Ideally, all validation should be inline ; that is, as soon as the user has finished filling in a field, an indicator should appear nearby if the field contains an error." / "7. Don’t Validate Fields Before Input is Complete ... avoid showing an error until the user has finished with the field and moved to the next field." / "For complex inputs such as new passwords, instant inline validation ... will prevent users from guessing" / "Don’t Use Validation Summaries as the Only Indication of an Error" / "don’t animate text — animated error messages are hard to read."
- Rule: validate on leaving a completed field; live feedback only for constructive helpers (password rules, character count); a top summary never replaces per-field messages.
- When: web and app forms. **Conflicts with GOV.UK G1** (GOV.UK: do not validate on blur). Reasonable reconciliation for the skill: never validate mid-typing; on-blur is acceptable for a field the user completed; on-submit always; public low-literacy services lean to GOV.UK.
- Label: **gap** (with a documented disagreement between sources).

### N5. Right half of the screen gets ~20% of attention; put only secondary content there
- Source: NN/g, "Horizontal Attention Leans Left" (2017 eyetracking update)
- URL: https://www.nngroup.com/articles/horizontal-attention-leans-left/
- Quote: "Web users spend 80% of their time viewing the left half of the page and 20% viewing the right half." / "Priority content should be front and center, keeping in mind that the right side of the page garners a lot less attention than the left, and that the very leftmost area should be reserved for navigation." / "Keep secondary content to the right. It won't be seen as much here, but that's okay" / "If you do use the right side for content , ensure that people actually look there by increasing visual prominence ." / "Centered layouts and wider screens don’t imply right fixations."
- Rule: placing something on the right is a decision to deprioritise it. Anything the user needs to act on stays in the left/centre reading path; the right side is for secondary material.
- When: LTR web pages on desktop (eyetracking was on maximised desktop browsers). Mirror for RTL. Less applicable to narrow mobile screens.
- Label: **gap**. This is the strongest primary evidence for the pending "오른쪽으로 미는 디자인을 함부로 쓰지 마십시오" rule. Note: NN/g does *not* frame it as eye-health; it frames it as attention cost, which supports the user's point that "eye exercise" is not a reason.

### N6. Labels above fields; never right-aligned labels
- Source: NN/g, "Website Forms Usability: Top 10 Recommendations" and "Group Form Elements Effectively Using White Space"
- URLs: https://www.nngroup.com/articles/web-form-design/ ; https://www.nngroup.com/articles/form-design-white-space/
- Quote: "Labels should be close to the fields they describe (immediately above the field for mobile and shorter desktop forms, or next to the field for extremely long desktop forms). Avoid ambiguous spacing, where labels are equidistant from multiple fields" / "the right-aligned labels make it more difficult to scan the form, for the same reasons for which right-aligned menu items impede scannability ."
- Rule: top labels by default; side labels only for very long desktop forms; label closer to its own field than to the next.
- When: web/mobile forms. Conflicts with macOS HIG convention (right-aligned labels in a centred two-column settings form; see A-section if verified).
- Label: **gap**.

### N7. Follow the platform's dialog button order; for web, pick by audience
- Source: NN/g, "OK–Cancel or Cancel–OK? The Trouble With Buttons"
- URL: https://www.nngroup.com/articles/ok-cancel-or-cancel-ok/
- Quote: "Following platform conventions is more important than optimizing an individual dialog box." / "Windows puts OK first / Apple puts OK last / If you're designing a desktop application for one of these two personal computer platforms, your choice is easy: Do what the platform owner tells you to do ." / "Make the most commonly selected button the default and highlight it (except if its action is particularly dangerous ...)"
- Rule: button order follows the host OS; label buttons by action; default = most common unless dangerous.
- When: desktop dialogs; web apps follow the majority OS of their users (NN/g's advice, article dated 26 May 2008: OK first). This is the "굳어진 관행" exception in the user's proposed rule.
- Label: **gap**. Qt: QDialogButtonBox "presents buttons in a layout that is appropriate to the current widget style", with layouts WinLayout, MacLayout, KdeLayout, GnomeLayout, AndroidLayout ("The button layout is specified by the current style." — Qt 6.12 docs, qdialogbuttonbox.html, via the Qt documentation tool). Worth a line in qt.md: give buttons roles and let the box order them.

### N8. Undo and an "emergency exit" for every state change
- Source: NN/g, "User Control and Freedom (Usability Heuristic #3)"
- URL: https://www.nngroup.com/articles/user-control-and-freedom/
- Quote: "Users often choose system functions by mistake and will need a clearly marked “emergency exit” to leave the unwanted state without having to go through an extended dialogue. Support undo and redo." / "it’s not completely clear whether pressing X will save the transfer arguments or cancel the transfer completely. In this case, it cancels the transfer entirely, so a Cancel label would have been better."
- Rule: every flow can be left, and the exit says what happens to the work (Cancel vs an ambiguous X).
- When: all.
- Label: **covered** for takeovers (interruptions.md "Always Leave a Door, and Name It"); **gap** for ordinary multi-step flows and undo generally.


---

## Apple Human Interface Guidelines

Fetched as the HIG's own JSON data (developer.apple.com/tutorials/data/design/human-interface-guidelines/<page>.json) and flattened to text, so quotes are the page text.

### A1. No alert for common, undoable actions, even destructive ones; alerts only for uncommon irreversible ones
- Source: Apple HIG, Alerts
- URL: https://developer.apple.com/design/human-interface-guidelines/alerts
- Quote: "Avoid displaying alerts for common, undoable actions, even when they’re destructive. For example, you don’t need to alert people about data loss every time they delete an email or file because they do so with the intention of discarding data, and they can undo the action." / "In comparison, when people take an uncommon destructive action that they can’t undo, it’s important to display an alert" / "Avoid using an alert merely to provide information." / "Avoid showing an alert when your app starts. ... you could show cached or placeholder data and a nonintrusive label that describes the problem."
- Rule: frequency × reversibility decides: frequent + undoable → no dialog (undo); rare + irreversible → alert. No informational alerts; no alerts on launch.
- When: all Apple platforms; generalises to Windows/web.
- Label: **gap** (agrees with N3; the skill has the dialog's wording but not when to show one).

### A2. Destructive button is never the default; Cancel always titled "Cancel"; destructive style only for actions the user did not deliberately choose
- Source: Apple HIG, Alerts and Buttons
- URLs: https://developer.apple.com/design/human-interface-guidelines/alerts ; https://developer.apple.com/design/human-interface-guidelines/buttons
- Quote: "Don’t assign the primary role to a button that performs a destructive action, even if that action is the most likely choice. Because of its visual prominence, people sometimes choose a primary button without reading it first." / "Use the destructive style to identify a button that performs a destructive action people didn’t deliberately choose. For example, when people deliberately choose a destructive action — such as Empty Trash — the resulting alert doesn’t apply the destructive style to the Empty Trash button because the button performs the person’s original intent." / "If you want to encourage people to read an alert and not just automatically press Return to dismiss it, avoid making any button the default button." / "Avoid using OK as the default button title unless the alert is purely informational."
- Rule: no Enter-to-destroy; red style marks surprise destruction, not the confirmation of what the user just asked for.
- When: desktop and mobile dialogs; keyboard-driven desktop especially (Return activates default).
- Label: **gap** (button labels covered; default/destructive roles not). Fits color.md "One Color, One Meaning" (red = danger).

### A3. Default button on the trailing side, Cancel on the leading side (Apple platforms)
- Source: Apple HIG, Alerts
- URL: https://developer.apple.com/design/human-interface-guidelines/alerts
- Quote: "Place buttons where people expect. In general, place the button people are most likely to choose on the trailing side in a row of buttons or at the top in a stack of buttons. Always place the default button on the trailing side of a row or at the top of a stack. Cancel buttons are typically on the leading side of a row or at the bottom of a stack."
- Rule: on Apple platforms, confirm = trailing (right in LTR). Contrast Windows (see M-section).
- When: macOS/iOS dialogs and sheets. This is an established convention (the "신호등 / ㅡㅁX" category in the user's proposal): right placement here is a platform contract, not decoration.
- Label: **gap**; must be written as a platform-conditional exception in any "don't push right" rule.

### A4. Most important items at the top and leading side
- Source: Apple HIG, Layout
- URL: https://developer.apple.com/design/human-interface-guidelines/layout
- Quote: "Order content by relative importance. People often start by viewing content in reading order — that is, from top to bottom and from the leading to trailing side — so place the most important items near the top and leading side of the window or display." / macOS: "Avoid placing controls or critical information at the bottom of a window. People often move windows so that the bottom edge is below the bottom of the screen."
- Rule: importance follows reading order; the trailing edge and the bottom of a desktop window are for less important things.
- When: all Apple platforms; macOS windows for the bottom-edge rule.
- Label: **gap**. Second primary source for the "don't push right" proposal (with N5).

### A5. Control sizes: iOS 44×44 pt default / 28×28 min; macOS 28×28 pt default / 20×20 min; spacing 12 pt (bezel) / 24 pt (no bezel)
- Source: Apple HIG, Accessibility
- URL: https://developer.apple.com/design/human-interface-guidelines/accessibility
- Quote: "| iOS, iPadOS | 44x44 pt | 28x28 pt |" / "| macOS | 28x28 pt | 20x20 pt |" / "Consider spacing between controls as important as size. ... about 12 points of padding around elements that include a bezel. For elements without a bezel, about 24 points of padding works well around the element’s visible edges."
- Rule: touch 44 pt; macOS pointer controls 28 pt default, 20 pt floor; spacing counts as much as size.
- When: iOS vs macOS.
- Label: **covered (skill stricter)**. The skill's 44/40 numbers are for the hit area, which it extends invisibly with a pseudo-element, so they do not contradict Apple's *visible* control sizes. The only friction: in a dense native toolbar, 40×40 hit areas on 28 pt macOS controls (or 24 px WCAG minimum) can collide, and the skill's collision rule then shrinks them. Apple's spacing guidance (12 pt / 24 pt) is a **gap** worth adding.

### A6. "Prominent" buttons: one or two per view; style, not size, marks the preferred choice
- Source: Apple HIG, Buttons
- URL: https://developer.apple.com/design/human-interface-guidelines/buttons
- Quote: "Keep the number of prominent buttons to one or two per view. Presenting too many prominent buttons increases cognitive load" / "Use style — not size — to visually distinguish the preferred choice among multiple options."
- Rule: at most one or two accent-filled buttons; equal sizes within a set.
- When: all Apple platforms.
- Label: **covered / slight conflict**: color.md says exactly one filled action per view; Apple allows two. GOV.UK (G7: "Avoid using multiple default buttons on a single page") agrees with "one". Keep the skill's rule; Apple is the outlier.

### A7. Ellipsis on a button or menu item that opens another window for more input (macOS)
- Source: Apple HIG, Buttons
- URL: https://developer.apple.com/design/human-interface-guidelines/buttons
- Quote: "Append a trailing ellipsis to the title when a push button opens another window, view, or app. Throughout the system, an ellipsis in a control title signals that people can provide additional input."
- Rule: "Export…" opens a dialog; "Export" acts at once.
- When: desktop (macOS and Windows share it). Not mobile.
- Label: **gap** (useful for Qt desktop apps).

### A8. Undo: label what will be undone, show the result, allow many levels
- Source: Apple HIG, Undo and redo
- URL: https://developer.apple.com/design/human-interface-guidelines/undo-and-redo
- Quote: "you can modify the menu item labels to identify the result. For example, a document-based app might use menu item labels like Undo Typing or Redo Bold." / "Show the results of an undo or redo. ... if people undo after deleting a paragraph in a document area that’s no longer onscreen, you might scroll the document to show the restored paragraph." / "Let people undo multiple times. Avoid placing unnecessary limits"
- Rule: undo names its target; reveals what it changed; unlimited within a session.
- When: editors and pro tools (desktop especially).
- Label: **gap** (write.md only has the 수정 취소 wording note).

### A9. Writing: no "we"; possessives sparingly; describe a setting's ON state; link to a setting instead of describing its location; no "oops"
- Source: Apple HIG, Writing (updated 16 Dec 2025)
- URL: https://developer.apple.com/design/human-interface-guidelines/writing
- Quote: "Avoid using we altogether because it may be unclear who the “we” in question refers to. This is particularly problematic in error messages like “We’re having trouble loading this content.” Something like “Unable to load content” is much clearer." / "“Favorites” conveys the same message as “Your Favorites,”" / "Describe what it does when turned on, and people can infer the opposite." / "If you need to direct someone to a setting, provide a direct link or button, rather than trying to describe its location." / "Interjections like “oops!” or “uh-oh” are typically unnecessary and can sound insincere."
- Rule: no "we" in UI copy; drop possessives; describe the ON state; link to settings instead of describing the path; no interjections in errors.
- When: all Apple platforms; applies generally.
- Label: **covered** (write.md: no persona, ON state, Do It Here, no Oops; its "Choose a password with at least 8 characters" example is Apple's). Adds a citable source for "no we".
- **Conflict note**: the same page says "Determine your app’s voice ... How do you want people to feel?" and "Empty states ... can provide a good opportunity to make people feel welcome ... can also showcase your app’s voice", and its Apple Watch example uses a "light and congratulatory" tone. That is a voice/tone model, which the skill's "no persona" rule rejects. Also: "use hint or placeholder text so people know how to format the information" is compatible (labels still required).

### A10. Reduce Motion: replace axis transitions with fades; reduce automatic/repetitive animation
- Source: Apple HIG, Accessibility
- URL: https://developer.apple.com/design/human-interface-guidelines/accessibility
- Quote: "When this setting is active, ensure your app or game responds by reducing automatic and repetitive animations, including zooming, scaling, and peripheral motion." / "Replacing transitions in x-, y-, and z-axes with fades to avoid motion" / "Avoiding animating into and out of blurs"
- Rule: reduced motion is not "no animation": swap movement for opacity; drop zoom/scale/parallax.
- When: all platforms.
- Label: **covered** briefly (animations.md "Honor reduced-motion preferences"). **Gap** in specifics: scale-on-press 0.96 is "scaling" and should be dropped under reduced motion; slides become fades.


---

## Material Design

The M3 dialog page (https://m3.material.io/components/dialogs/guidelines) is JavaScript-only and returned no body through any fetch path; M3 snackbar returned only a stub. The quotes below are from Material 2 (m2.material.io), which the site marks "no longer maintained". Treat M3 wording as **unverified**.

### M1. Confirming action on the right, dismissive directly to its left; max two actions; no "Learn more" third button
- Source: Material Design 2, Dialogs
- URL: https://m2.material.io/components/dialogs
- Quote: "Confirming actions ... They are placed on the right side of the screen." / "Dismissive actions ... are placed directly to the left of a confirming action." / "Dialogs should contain a maximum of two actions." / "Providing a third action such as “Learn more” is not recommended as it navigates the user away from the dialog, leaving the dialog task unfinished." / Titles should "Avoid apologies (“Sorry for the interruption”), alarm (“Warning!”), or ambiguity (“Are you sure?”)" / "Do: Disable confirming actions (1) until a choice is made. Dismissive actions are never disabled."
- Rule: Android/web Material: confirm right, cancel left; two actions max; no apology/alarm/"Are you sure?" titles.
- When: Android and Material web. Same direction as Apple (A3), opposite to Windows (W1).
- Label: title wording **covered** (write.md). Button order **gap** (platform-conditional). "Disable confirming actions until a choice is made" **conflicts with GOV.UK G8** (avoid disabled buttons); note both positions.

### M2. Snackbar with Undo instead of a confirmation; one at a time; 4–10 s; never the only path to a core action
- Source: Material Design 2, Snackbars
- URL: https://m2.material.io/components/snackbars
- Quote: "Only one snackbar may be displayed at a time." / "To allow users to amend choices, display an "Undo" action." / "They automatically disappear from the screen after a minimum of four seconds, and a maximum of ten seconds." / "Snackbars shouldn’t be the only way to access a core use case" / "Don’t use a filled or elevated button in a snackbar, as it draws too much attention." / "In wide layouts, snackbars can be left-aligned or center-aligned ... Don't: Avoid placing snackbars flushed to one edge of the layout."
- Rule: undoable result + short-lived toast with one Undo action; no stacking; one text action.
- When: mobile and web; desktop apps can use the same pattern (Gmail undo send, see U1).
- Label: **gap** (the skill has no toast/undo rules). Note Material's wide-layout guidance puts the toast left or centre, not flush right: one more point for the "don't push right" proposal, while many web toasts default to bottom-right.


---

## Microsoft (Windows app design, Win32 UX guidelines, Microsoft Writing Style Guide)

### W1. Windows dialog button order is the reverse of Apple/Material: "do it" leftmost, safe action rightmost; whole row right-aligned
- Sources: Windows App SDK "Dialog controls"; Win32 UX Guidelines "Dialog Boxes"
- URLs: https://learn.microsoft.com/en-us/windows/apps/design/controls/dialogs-and-flyouts/dialogs ; https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box
- Quote: "The "do it" action button(s) should appear as the leftmost buttons. The safe, nondestructive action should appear as the rightmost button." / "Ensure that your dialog has at least one button corresponding to a safe, nondestructive action like "Got it!", "Close", or "Cancel"." / "By default, no default button is set." / Win32: "Right-align commit buttons in a single row across the bottom of the dialog box ... Do this even if there is a single commit button (such as OK)." / order (a bulleted list on the page): "OK/[Do it]/Yes", "[Don't do it]/No", "Cancel", "Apply (if present)", "Help (if present)" / "Don't use dialogs for errors that are contextual to a specific place on the page, such as validation errors"
- Rule: on Windows, the commit row is right-aligned but the affirmative button is the leftmost within it.
- When: Windows desktop apps (Qt: QDialogButtonBox picks the order from the current style; see N7). This is the "Windows ㅡㅁX" category of settled convention the user named.
- Label: **gap**. Any "don't push right" rule needs an explicit exception: platform dialog command rows (Windows right-aligned row; macOS default trailing) and window caption buttons. Use the toolkit's button box rather than hand-ordering.

### W2. Don't confirm commit buttons; don't disable them; confirmations only for catastrophic / inconsistent / costly actions; frequent confirmations train users to click through
- Sources: Win32 UX Guidelines "Dialog Boxes" and "Confirmations"
- URLs: https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box ; https://learn.microsoft.com/en-us/windows/win32/uxguide/mess-confirm
- Quote: "Don't confirm commit buttons. Doing so unnecessarily can be very annoying. Exceptions: The action is potentially catastrophic. ..." / "Don't disable commit buttons." / "Do users perform the action frequently? If so, consider an alternative design. Frequent confirmations are annoying and have little value because users learn to respond without thinking." / "Is the user about to abandon a task? If so, don't confirm." / "Provide undo. ... deleting a file in Microsoft Windows usually doesn't require a confirmation because deleted files can be recovered from the Recycle Bin." / "if only one response is likely (say 98 percent of the time), the confirmation is clearly unnecessary and should be removed."
- Rule: same as NN/g N3 and Apple A1, plus a usable test: if one answer is chosen ~98% of the time, delete the confirmation.
- When: desktop (Windows), generalises.
- Label: **gap** (third independent source for "undo over confirm"; second against disabled commit buttons, with G8).
- **Minor conflict**: the same page says "you can purposely use generic commit button labels to force users to read the main instructions and prevent hasty decisions." This contradicts the skill (and NN/g, Apple) on naming buttons by the action. Recommend the skill keep its rule; note the dissent.

### W3. Sentence-style capitalization for UI labels, titles, buttons; no all-caps for emphasis
- Source: Microsoft Writing Style Guide, Capitalization
- URL: https://learn.microsoft.com/en-us/style-guide/capitalization
- Quote: "Microsoft style uses sentence-style capitalization. ... Capitalize the first word of a sentence, heading, title, UI label (such as the name of a button or checkbox), or standalone phrase." / "Don't use all uppercase for emphasis." / "Don't use internal capitalization (such as AutoScale or e-Book) unless it's part of a brand name."
- Rule: English UI copy in sentence case.
- When: English locales; Windows and web. Apple's HIG instead uses title case for button and alert-fragment titles (A-section: "As with all button titles, use title-style capitalization") and tells apps to pick a style per element type and keep it.
- Label: **gap** (write.md only says to note the product's capitalization). The skill could say: follow the platform (Windows/Material: sentence case; Apple: title case for buttons and menu items), one style per element type, never all-caps for emphasis. The skill's "COMMANDER ACCESS" example already touches all-caps costume.

### W4. Windows voice: "warm and relaxed", "don't worry", "we couldn't" — CONFLICT
- Source: Windows app design, "Writing style"
- URL: https://learn.microsoft.com/en-us/windows/apps/design/style/writing-style
- Quote: "Research shows that people respond best to a writing style that's friendly, helpful, and concise." / heading "Be warm and relaxed", body: "Above all else, you don't want to scare off the user. Be informal, be casual ... Your app should take responsibility instead, and offer welcoming guidance" / example marked as the better version: "We couldn't upload the picture. If this happens again, try restarting the app. But don't worry — your picture will be waiting when you come back." / "Be warm and relaxed by using a conversational tone"
- Rule: Fluent's voice is a friendly persona that takes responsibility ("we") and reassures ("don't worry").
- When: Windows consumer apps.
- Label: **conflict**. Directly opposite to write.md "The Product Has No Persona" (bans "Don't worry", the program as a character, reassurance and promises about the next visit). Apple (A9) bans "we"; GOV.UK bans "sorry" and "please". The skill's position is defensible, but it should know it departs from Microsoft's published voice and say why (Korean register: a friendly persona reads as 해요체 small talk; sources that ban "we"/"sorry"/"oops": Apple, GOV.UK).


---

## WCAG 2.2 (W3C "Understanding" documents)

### C1. 2.5.8 Target Size (Minimum), AA: 24×24 CSS px, or spacing so 24 px circles don't overlap
- URL: https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- Quote: "The size of the target for pointer inputs is at least 24 by 24 CSS pixels, except when: Spacing Undersized targets (those less than 24 by 24 CSS pixels) are positioned so that if a 24 CSS pixel diameter circle is centered on the bounding box of each, the circles do not intersect another target ..." / "this criterion is scoped to all pointer input modalities – not just touch, but also mouse, trackpad, stylus and others. Requiring large, touch-optimized minimum sizes would ..." / exceptions include "Inline" (links in a sentence) and "Equivalent".
- Rule: legal/compliance floor 24 px for all pointers; inline links exempt.
- When: web (and a reasonable desktop floor).
- Label: **covered (skill stricter)**: the skill's 44 touch / 40 dense-desktop hit areas exceed the 24 px floor. Gap: the spacing alternative and the inline-link exception, which matter when a dense toolbar cannot fit 40 px hit areas (see A5).

### C2. 3.3.7 Redundant Entry, A: don't ask for the same information twice in one process
- URL: https://www.w3.org/WAI/WCAG22/Understanding/redundant-entry.html
- Quote: "Information previously entered by or provided to the user that is required to be entered again in the same process is either: auto-populated, or available for the user to select." / "The autocomplete feature of browsers is not considered sufficient" / "tick a checkbox to populate inputs with the same values as previously entered (e.g., my billing address is the same as my shipping address)." Exceptions: essential, security, no longer valid.
- Rule: multi-step flows carry earlier answers forward (prefill or "same as above").
- When: multi-step forms, setup wizards, checkouts; any platform.
- Label: **gap** (pairs with GOV.UK G2 keep-input and G6 check-answers).

### C3. 3.3.8 Accessible Authentication (Minimum), AA: no recall/transcription tests without an alternative; allow paste and password managers
- URL: https://www.w3.org/WAI/WCAG22/Understanding/accessible-authentication-minimum.html
- Quote: "A cognitive function test (such as remembering a password or solving a puzzle) is not required for any step in an authentication process unless that step provides at least one of the following: Alternative ... Mechanism ..." / "Examples of mechanisms that satisfy this criterion include: support for password entry by password managers to reduce memory need, and copy and paste to reduce the cognitive burden of re-typing." / In Brief: "Don't make people solve, recall, or transcribe something to log in." / "Some people with cognitive disabilities cannot solve puzzles, memorize a username and password, or retype one-time passcodes."
- Rule: never block paste or autofill in password and code fields; one-time codes should be pasteable (or autofilled); avoid transcription CAPTCHAs.
- When: login, pairing, 2FA on web and apps.
- Label: **gap**. Natural addition to interruptions.md "Codes and Secrets on Screen" (which covers showing codes, not entering them).

### C4. 2.4.11 Focus Not Obscured (Minimum), AA: sticky headers/footers/banners must not hide the focused element
- URL: https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html
- Quote: "When a user interface component receives keyboard focus, the component is not entirely hidden due to author-created content." / "Typical types of content that can overlap focused items are sticky footers, sticky headers, and non-modal dialogs." / "A notification implemented as sticky content, such as a cookie banner, will fail this success criterion if it entirely obscures a component receiving focus. Ways of passing include ... using scroll padding so the banner does not overlap other content."
- Rule: use scroll-padding for sticky chrome; toasts/banners must not cover the focused control.
- When: web with sticky chrome; desktop apps with floating panels.
- Label: **gap** (the skill has no focus-visibility rules at all; SKILL.md lists focus among states to walk).

### C5. 3.2.6 Consistent Help, A: help/contact mechanisms in the same relative place across pages
- URL: https://www.w3.org/WAI/WCAG22/Understanding/consistent-help.html
- Quote: "If a web page contains any of the following help mechanisms, and those mechanisms are repeated on multiple web pages within a set of web pages, they occur in the same order relative to other page content" / "This is distinct from interface-level help, such as contextual help ... and instructional text in a form."
- Rule: the help entry point does not move between screens.
- When: multi-page web services; apps with a help/contact link.
- Label: **gap, low priority** (the skill's info-button shelf is contextual help, which this SC excludes).

### C6. 2.3.3 Animation from Interactions (AAA): interaction-triggered motion can be turned off
- URL: https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html
- Quote: "Motion animation triggered by interaction can be disabled, unless the animation is essential to the functionality or the information being conveyed." / "Take advantage of the reduce motion feature in the user agent or operating system." / "Decorative elements move in and out of view horizontally when the essential page content is scrolled vertically."
- Rule: any motion a user's action triggers must be switchable off, via the OS setting or an in-app control, unless essential.
- When: web (AAA); a good default for all platforms.
- Label: **covered** (animations.md honours reduced motion). Gap detail: scroll-linked parallax is the named failure case.


---

## Korean companies (Toss, Daangn/SEED)

Fetched with curl from the first-party pages; quotes are the page text.

### K1. Toss mandates 해요체 for every product string; Daangn SEED's examples are all 해요체 — CONFLICT with the skill's Korean Register
- Sources: Apps in Toss Developer Center "UI/UX 가이드" (Toss's published rules for partner mini-apps); Daangn SEED "Voice and Tone" and "Writing"
- URLs: https://developers-apps-in-toss.toss.im/design/consumer-ux-guide ; https://seed-design.io/foundations/voice-and-tone ; https://seed-design.io/foundations/writing
- Quotes: Toss: "1. 해요체 제품 안의 모든 문구는 '해요체'로 써요. 일관성 있는 사용자 경험을 만들 수 있도록 상황, 맥락을 불문하고 모든 문구에 해요체를 적용해주세요." / "4. 캐주얼한 경어 제품 안에서 '~시겠어요?', '시나요?', '~께' 같은 과도한 경어를 쓰지 않아요. 최대한 캐주얼하고 친근한 말투를 쓰는 게 좋아요." / "'되어요'는 모두 '돼요'로 통일". SEED: heading "활기차고 친절한", bullet "이야기하듯 친근하게 말해요." / "존칭어 사용을 최소화해요." (Do: "최대 2개의 글을 등록할 수 있어요." Don't: "...등록하실 수 있어요.") / SEED error example marked Do: "죄송합니다. 일시적으로 서비스를 사용할 수 없어요. 잠시 후 다시 시도해주세요." / "상대방과 대화할 수 없어요." (Do) vs "상대방과 대화가 불가능합니다." (Don't, as 한자어/stiff).
- Rule (theirs): Toss states the rule outright. SEED states no register rule (the word 해요체 does not appear on either SEED page); its rules ask for a spoken, friendly voice and minimal 존칭, and every Do example is 해요체, including one that replaces a 합니다체 + 한자어 sentence. SEED's own Do example for an error opens with 죄송합니다.
- When: consumer mobile apps (fintech, marketplace), high-frequency, broad audience.
- Label: **conflict**. The skill bans 해요체 statements and allows -십시오 (high honorific); Toss mandates 해요체 and calls -시- forms 과도한 경어, and SEED writes in 해요체 by example. Two major consumer apps disagree with the skill; a Korean first-party source that prescribes 합니다체 exists only for developer documentation (K6). The skill's position may still be right for its domain (desktop tools, system utilities, settings, where a "friend" voice reads as unserious), but the rule should state its scope (tools/system software/pro apps) rather than present 해요체 as wrong in general. Recommend: keep 합니다체/noun phrases for tools; acknowledge consumer apps (Toss/Daangn style) use 해요체 by design; never mix within one product (all three agree on consistency).

### K2. Toss dark-pattern policy: no bottom sheet on entry, no interrupt on Back, always a way out, no surprise ads, CTA must predict the next screen
- Source: Apps in Toss "UI/UX 가이드" → 다크패턴 방지 정책 (review gate: violations are rejected or delisted)
- URL: https://developers-apps-in-toss.toss.im/design/consumer-ux-guide
- Quote: "기준을 지키지 않았거나 다크패턴이 확인되면 검수가 승인되지 않고, 출시 후에 확인된 경우에도 서비스 노출이 제한되거나 중단될 수 있어요." / "1. 서비스에 진입하자마자 바텀시트가 뜨는 경우 ... 알림 동의를 요청하는 바텀시트도 여기에 포함돼요." / "2. 뒤로 가기 버튼을 눌렀을 때, 이전 화면을 막는 바텀시트가 뜨는 경우" / "3. 나갈 수 있는 선택지가 없는 경우" / "4. 예상하지 못한 순간에 광고가 노출되는 경우" / "5. CTA 버튼만 보고 다음 행동을 예상할 수 없는 경우 ... 화면에서 이미 설명한 가치를 CTA에 똑같이 반복해서, 버튼을 눌렀을 때 어떤 화면이나 행동으로 이어지는지 알 수 없는 경우" / writing: "5. 부정적이거나 호소하는 감정 표현은 피해주세요. 사용자에게 불쾌감을 주거나 애원, 호소처럼 느껴지는 표현은 다크 패턴에 해당해요." / graphics: "기다릴 필요가 없는데 로딩 애니메이션을 사용하는 경우 사용자가 상황을 오해할 수 있어요."
- Rule: launch is for the user's goal (no consent/ad sheet at entry); Back always works; every sheet has a way out; CTA names where it leads, not the value already described; pleading copy = confirmshaming.
- When: consumer mobile; also any app with permission prompts and upsells.
- Label: **gap / partly covered**. interruptions.md covers exits on takeovers and Apple A1 covers "no alert at launch"; the Back-button interrupt, consent-at-entry and CTA-predicts-next-screen rules are new. Confirmshaming ban aligns with the no-salesperson rule.

### K3. Dialog dismiss button reads 닫기, not 취소 (Toss)
- Source: Apps in Toss "UI/UX 가이드" → UX 라이팅
- URL: https://developers-apps-in-toss.toss.im/design/consumer-ux-guide
- Quote: "다이얼로그 왼쪽 버튼은 닫기로 문구를 통일해요. 취소는 사용자가 하고 있는 작업이 취소된다고 오해할 수 있어 쓰지 않아요."
- Rule: in Korean, the dismiss button of a dialog is 닫기, because 취소 is read as "cancel my work/transaction".
- When: Korean UI; strongest where a flow involves money or a submitted task.
- Label: **gap**, and a localisation-level **conflict** with Apple ("Always use the title “Cancel” for a button that cancels an alert’s action"). Echoes write.md's own example that 실행 취소 was misread. Note Toss places 닫기 on the left (Apple/Material order).

### K4. Predictable hint: the CTA and the sentence before it say what happens on the next screen
- Source: Toss Tech, "토스의 8가지 라이팅 원칙들"
- URL: https://toss.tech/article/21022
- Quote: "다음 화면을 예상할 수 있는 문장을 씁니다. ... 종종 결과적으로 사용자가 얻을 수 있는 이익을 설명하느라, 당장 다음 화면에서 무슨 일이 일어날지 쓰지 않게 되는 경우가 있는데요." (example: a [다른 곳에서 후불결제 하기] button that opened a survey) / heading "Suggest over force", body: "특정 행동을 강요하거나 공포감을 주고 있지 않은가? ... 불필요한 공포감을 조성해서 우리가 원하는 방향으로 유도하는 것도 피해야 해요." / "Remove empty sentences ... 한 화면 안에서 똑같은 말을 불필요하게 반복해서 쓰지 않는 거죠."
- Rule: a button is named by the immediate next step, not the eventual benefit; no fear-based nudges.
- When: all, especially multi-step consumer flows.
- Label: **gap** for "immediate next step, not eventual benefit" (write.md names buttons by action but doesn't warn against benefit-labelled buttons); "Remove empty sentences" **covered** (Cut Filler); "Suggest over force" **covered** in spirit (interruptions.md: fear from the frame). **Conflict**: "Find hidden emotion ... 공감하는 문장으로 사용자와 유대감을 만들어요" and the Casual/Emotional core values contradict "no persona".

### K5. SEED mechanics: Arabic numerals; no period on titles, ≥20pt text, buttons, labels; state names written solid (예약중) but spaced in sentences; exclamation marks rarely
- Source: Daangn SEED "Writing"
- URL: https://seed-design.io/foundations/writing
- Quote: "수를 표현할 때는 아라비아 숫자를 사용해요." (Do "당근 1개", Don't "당근 한 개") / "마침표는 평서문이나 명령문의 마지막에 사용해요. 단, 아래의 경우에는 마침표를 사용하지 않아요. 메인 타이틀 영역 문구 / 큰 글씨(20pt 이상)로 들어가는 문구 / 버튼, 메뉴, 라벨에 들어간 문구" / "띄어쓰기는 기능명, 서비스명, 상태값 자체를 의미할 때는 붙여써요." (Do "[예약중]으로 바꿔보세요", but "예약 중일 때는 채팅할 수 없어요.") / "느낌표는 꼭 필요한 순간에 사용해요. 반복적인 느낌표는 의미를 잃어요." / "기능의 이름보다는 기능의 목적을 전달해요."
- Rule: punctuation and numeral rules for Korean UI.
- When: Korean UI, all platforms.
- Label: **gap** (punctuation/numerals/status-name spacing are not in write.md). "Purpose over feature name" is **covered** (Say What the User Gets). SEED allows some exclamation marks; the skill bans them (minor conflict).


### K6. Kakao Developers documentation style: 합니다체; no -십시오 and no -세요 in instructions
- Source: Kakao Developers, "문서 스타일 가이드" (developer documentation, not product UI)
- URL: https://developers.kakao.com/docs/ko/documentation-guideline/document-style-open
- Quote: "서술형 문장은 니다. 로 마칩니다." / "행동을 유도하는 문장은 합니다., 해야 합니다. 를 사용합니다. 하시기 바랍니다., 하십시오. 와 같은 격식체 또는 하세요. 와 같은 비격식체를 사용하지 않습니다." (Good: "카카오 API를 사용하려면 카카오디벨로퍼스에 앱을 등록해야 합니다." Bad: "...등록하십시오.") / "목록과 표에선 개조식 문장을 사용합니다."
- Rule: documentation in 합니다체; instructions phrased as "~해야 합니다", not -십시오 or -세요; lists and tables in 개조식 (noun-ending fragments).
- When: Korean developer docs, READMEs, help pages.
- Label: **covered** for READMEs (write.md: READMEs use -다 or 합니다체) and for noun phrases in lists. **Conflict (minor)** with write.md's instruction endings: the skill picks -십시오 or -세요, both of which Kakao's doc guide bans. This is the only first-party Korean source found that prescribes 합니다체, and it is for documentation, not UI.

---

## Dark patterns (regulators)

### D1. EDPB Guidelines 03/2022 on deceptive design patterns: pre-ticked boxes are not consent; emotional steering; longer-than-necessary opt-outs; language discontinuity; lacking hierarchy
- Source: European Data Protection Board, Guidelines 03/2022 v2.0 (adopted Feb 2023), PDF text extracted with pdftotext
- URL: https://www.edpb.europa.eu/system/files/2023-02/edpb_03-2022_guidelines_on_deceptive_design_patterns_in_social_media_platform_interfaces_v2_en_0.pdf
- Quote: "consent always needs to be provided by a clear affirmative act, so that pre-ticked boxes or inactivity of the users do not constitute consent." / "With the Emotional Steering deceptive design pattern, wordings or visual elements (such as style, colours, pictures or others) are used in a way that conveys information to users in either a highly positive outlook, making users feel good, safe or rewarded, or a highly negative one, making users feel anxious, guilty or punished." / 4.4.2 "Longer than necessary": "When users try to activate a control related to data protection, the user journey is made in a way that requires more steps from users, than the number of steps necessary for the activation of data invasive options." / categories "Overloading ... Continuous prompting, Privacy Maze and Too Many Options", "Fickle ... Lacking hierarchy, Decontextualising, Inconsistent Interface and Language Discontinuity", "Obstructing ... Dead end, Longer than necessary and Misleading action".
- Also: "4.1.1 Continuous prompting: Pushing users to provide more personal data than necessary ... by repeatedly asking users to provide data or to consent to a new purpose of processing. ... Users are likely to end up giving in, wearied from having to refuse the request each time they use the platform" / "4.5.4 Language discontinuity: Information related to data protection is not provided in the official language(s) of the country where users live, whereas the service is."
- Scope: the guidelines are addressed to social media platforms ("practical recommendations to social media providers as controllers of social media") under GDPR; the patterns generalise, but the legal reading is specific to that scope.
- Rule: no pre-checked consent; the privacy-protective choice takes no more steps than the invasive one; no guilt/reward wording around choices; no repeated prompting after a refusal; information in the user's language.
- When: any product collecting data or consent (EU law applies via GDPR; good practice everywhere).
- Label: **gap** (pre-checked boxes, opt-out symmetry). "Continuous prompting" = write.md "Respect a refusal ... stop asking" (**covered**); "Emotional Steering" matches no-salesperson/no-friend (**covered**); "Language Discontinuity" = "Every Language, Fully" (**covered**, now with a regulator citation).

### D2. Korea FTC (공정거래위원회) 「온라인 다크패턴 자율관리 가이드라인」 (31 Jul 2023): 4 categories, 19 types
- Source: KFTC; existence confirmed via the government briefing page; the type list below comes from the search-index text of the KFTC document viewer (the viewer and attachment downloads did not load through any fetch path).
- URLs: https://www.korea.kr/briefing/pressReleaseView.do?newsId=156583129 (confirmed: "공정거래위원회(위원장 한기정)는 온라인 다크패턴을 4개 범주, 19개 세부 유형으로 구분하고 각 유형별로 상세한 설명과 함께 사업자 관리사항 및 소비자 유의사항을 담은 「온라인 다크패턴 자율관리 가이드라인」을 발표했다.") ; http://www.ftc.go.kr/www/previewBbsAtchmnfl.do?key=12&fileNo=45609 (not loadable)
- Quote (search snippet, **not fetched**): types include "숨은 갱신, 순차공개 가격책정, 몰래 장바구니 추가 / 거짓 할인, 거짓 추천, 유인 판매, 위장 광고, 속임수 질문, 잘못된 계층구조, 특정옵션의 사전선택 / 취소·탈퇴 등의 방해, 숨겨진 정보, 가격비교 방해, 클릭 피로감 유발 / 반복간섭, 감정적 언어사용, 시간제한 알림, 낮은 재고 알림, 다른 소비자의 활동 알림"; "이 가이드라인은 법적 구속력이 없으며".
- Rule: Korean names for the same patterns; "잘못된 계층구조" (visual hierarchy that makes the business-favoured option look like the only one) is directly relevant to a design skill.
- When: Korean e-commerce and apps.
- Label: **gap**; citation partly **unverified** (see above). Note for the maintainer: 잘못된 계층구조 interacts with color.md "Fill One Action per View" — the filled button must not be used to make a refusal look unavailable.

### D3. FTC "Bringing Dark Patterns to Light" (Sept 2022)
- URL: https://www.ftc.gov/reports/bringing-dark-patterns-light (landing page fetched; the PDF returned 404 to curl and was unreadable through perplexity_fetch)
- Label: **unverified**; no quotes taken. EDPB (D1) and Toss (K2) cover the same ground with verified text.


---

## Perceived performance (Superhuman, Linear, Gmail)

### P1. 100 ms as a ceiling (aim <50 ms); local data; minimal animation; every action has a shortcut; shortcut hints in the UI; Cmd+K command palette
- Source: Superhuman blog, "Why Superhuman Mail is built for speed: applying the 100ms rule to email"
- URL: https://blog.superhuman.com/superhuman-is-built-for-speed/
- Quote: "The concept comes from Gmail creator Paul Buchheit, who said that 100ms is the threshold “where interactions feel instantaneous”." / "Superhuman Mail treats the 100ms rule as the maximum, and actually aims for latency less than 50ms whenever possible." / "it also stores information locally and relies on caching" / "Superhuman Mail uses minimal animations, so no time is wasted on loading them." / "makes it easy to learn how to do things the fastest way by showing keyboard shortcut hints right in the user interface. ... they can always pull up the command library and find exactly what they need, rather than scrolling through menus." / "Keyboard Shortcuts: every action has a blazingly fast shortcut" / "Superhuman Command: tap Cmd+K to find what you need in seconds when you don't know the shortcut."
- Rule: for high-frequency pro tools: respond from local state within 100 ms, keep animation minimal, give every action a key, show the key on the control, and offer a searchable command palette for discoverability.
- When: desktop/web pro tools used daily (mail, issue trackers, editors). Not for infrequent consumer flows (where GOV.UK one-thing-per-page applies). This frequency split is the clearest "when is it useful" axis in the whole survey.
- Label: shortcut hints on controls **covered** (write.md "A shortcut is taught where it is used"); minimal animation **covered** (Motion Restraint); **gap**: latency budget, command palette, every-action-has-a-key.

### P2. Local-first / optimistic: actions don't wait for the network; show sync state honestly
- Source: Linear, "Rebuilding Linear’s delta sync read path"
- URL: https://linear.app/now/rebuilding-delta-sync-read-path
- Quote: "Linear is a local-first application. Each client maintains a local database so that creating an issue, changing its status, or navigating a workspace doesn’t require a network round trip. That makes the app feel immediate"
- Rule: apply the user's change to the UI immediately and reconcile in the background; pair with undo and an honest pending/sync indicator (write.md already requires honest status).
- When: collaborative web/desktop tools with frequent small edits. Not for payments or irreversible server actions.
- Label: **gap** (honest status **covered** in write.md "Status must be honest").

### P3. Undo Send: a short delay window instead of a confirmation
- Source: Google, Gmail Help "Unsend or recall a sent email"
- URL: https://support.google.com/mail/answer/2819488?hl=en
- Quote: "In the bottom left, you'll see "Message sent" and the option to "Undo" or "View message"." / "Next to "Undo Send," select a Send cancellation period of 5, 10, 20, or 30 seconds."
- Rule: for an action that can't be reversed after it reaches the server, delay the commit a few seconds and show Undo, rather than asking "Are you sure?" first.
- When: frequent, mostly-intended, hard-to-reverse actions (send, post, transfer to self). Combine with N3/A1/W2.
- Label: **gap**. Also note the toast is bottom-left (leading edge), not bottom-right.

---

## Voice-and-tone guides that conflict with "the product has no persona"

### V1. Mailchimp: a defined persona ("compassionate business partner"), offbeat humour — but no fluffy metaphors or "cheap plays to emotion"
- Source: Mailchimp Content Style Guide, Voice and Tone
- URL: https://styleguide.mailchimp.com/voice-and-tone/
- Quote: "we speak like the experienced and compassionate business partner we wish we’d had way back when." / "Using offbeat humor and a conversational voice, we play with language to bring joy to their work." / "we avoid distractions like fluffy metaphors and cheap plays to emotion." / "it’s always more important to be clear than entertaining" / "You have the same voice all the time, but your tone changes." / about the mascot: "he does not talk. Don't write in his voice."
- Rule (theirs): a constant brand voice with a defined character; tone adapts to the reader's state; humour allowed when natural.
- When: marketing-adjacent SaaS (consumer and small-business).
- Label: **conflict** (persona, humour) with partial agreement (no fluffy metaphors = "Not a Writer"; clarity over entertainment). The voice/tone split (constant voice, situational tone) is the industry-standard model the skill rejects; worth one line acknowledging it.

### V2. Atlassian: personality "Bold, Optimistic, Practical, with a wink" — but errors and warnings get plain "satisfy" tone
- Source: Atlassian Design System, Voice and tone
- URL: https://atlassian.design/foundations/content/voice-tone
- Quote: "Our voice is essentially Atlassian's personality and is made up of the following traits: Bold / Optimistic / Practical, with a wink" / "Write in an upbeat, friendly way." / for "warning messages, information messages, and error messages": "Provide quick and thorough answers, guidance, actions, and instructions (rather than trying to lead, inspire, motivate, delight, or encourage). Simply tell people what they need to know and get out of the way." / "Delight means little flourishes, not humor or being cheeky."
- Rule (theirs): personality traits in most copy, dropped to plain answers in warnings, errors and info messages.
- When: team/pro SaaS (Jira, Confluence).
- Label: **conflict** on persona in general; **agreement** for errors/warnings, where Atlassian itself drops the personality. Supports narrowing any disagreement: even persona-driven systems go plain where the user must act.

### V3. Shopify Polaris content guidelines
- URLs tried: https://polaris-react.shopify.com/content/voice-and-tone and https://polaris-react.shopify.com/content/actionable-language (both now redirect to https://shopify.dev/docs/api/polaris, an API index with no content guidance)
- Label: **unverified / retired**. Polaris's old content guidelines are no longer published at those URLs; no quotes taken.

---

## prefers-reduced-motion

### R1. MDN: reduced motion means remove, reduce **or replace** non-essential motion; scaling and panning large objects are triggers
- Source: MDN Web Docs, prefers-reduced-motion
- URL: https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
- Quote: "The setting is used to convey to the browser on the device that the user prefers an interface that removes, reduces, or replaces motion-based animations." / "Animations such as scaling or panning large objects can be vestibular motion triggers."
- Rule: under `prefers-reduced-motion: reduce`, remove, reduce or replace non-essential motion, starting with scaling and panning.
- When: web; Qt has no direct equivalent media query, so desktop apps read the OS setting.
- Label: **covered** (animations.md). Same specificity gap as A10: name what to swap (slide → fade; drop scale-on-press and staggered translate under `reduce`).


---

## Ranking by usefulness for the skill (most useful first)

1. **Undo over confirmation; confirm only rare + irreversible; no default on destructive** — N3, A1, A2, W2, M2, P3 (gap; five independent sources agree)
2. **Right side = deprioritised; importance follows reading order (leading/top); platform dialog rows are the exception** — N5, A4, G7, plus the platform-order exceptions A3 / W1 / M1 / N7 (gap; primary evidence for the pending "오른쪽으로 미는 디자인" rule)
3. **Korean register conflict: Toss mandates 해요체 and calls -시- forms 과도한 경어; SEED's examples use 해요체; only Kakao's developer-docs guide prescribes 합니다체 (and bans -십시오/-세요)** — K1, K6 (conflict; scope the skill's rule to tools/system software or justify it)
4. **Loading feedback by duration: nothing <1 s, spinner 2–10 s, skeleton only for full-page loads, percent-done + cancel >10 s** — N1, N2 (gap)
5. **Form error handling: validate on submit (GOV.UK) or after field completion (NN/g), never mid-typing; keep input; summary + focus; message beside field** — G1, G2, N4 (gap; documented disagreement on blur)
6. **Persona conflict: Microsoft Fluent "warm and relaxed / don't worry / we", Mailchimp persona, Atlassian personality, Apple "voice", Toss "Find hidden emotion"** — W4, V1, V2, A9, K4 (conflict; but Atlassian and GOV.UK go plain for errors, Apple bans "we")
7. **Visible-help split by audience (GOV.UK hint text vs details)** — G9 (partial conflict with "Explanations Go on the Shelf")
8. **Avoid disabled buttons; explain on press** — G8, W2 (gap; Material M1 disagrees)
9. **Paste and password managers allowed in code/password fields; no transcription tests** — C3 (gap; extends interruptions.md "Codes and Secrets")
10. **Dark-pattern rules: no pre-checked consent, opt-out no longer than opt-in, no consent sheet at launch, Back never blocked, CTA predicts next screen, no pleading copy** — D1, K2, D2 (gap)
11. **One thing per page for infrequent flows; check-answers page; don't ask twice** — G5, G6, C2 (gap; frequency-conditional by the source's own words)
12. **Error wording details: echo the label; ban "invalid", "required", "please", "sorry"; one message per failure kind** — G3, G4 (mostly covered; specific additions)
13. **Korean mechanics: Arabic numerals; no period on titles/buttons/labels; 닫기 not 취소 for dismiss; state names solid** — K3, K5 (gap)
14. **Perceived performance for daily-use tools: <100 ms, local-first, every action a key, Cmd+K palette** — P1, P2 (gap; pro/high-frequency only)
15. **Focus not obscured by sticky chrome/toasts** — C4 (gap)
16. **Capitalization per platform (sentence case Windows/Material, title case Apple buttons); no all-caps emphasis** — W3, A9 (gap)
17. **Labels above fields; never right-aligned labels** — N6 (gap)
18. **Ellipsis on commands that open a dialog (desktop)** — A7 (gap)
19. **Undo labels its target and reveals the change** — A8 (gap)
20. **Reduced motion specifics (slide→fade; drop scale)** — A10, R1, C6 (covered; specificity gap)
21. **Consistent help location** — C5 (low)
22. **Control sizes and spacing** — A5, C1 (covered, skill stricter; add Apple's 12/24 pt spacing)

## Could not verify (no quotes taken)

- Material Design 3 dialog and snackbar guidelines (m3.material.io is JavaScript-only; no body via direct, Perplexity or Wayback). Material 2 used instead, which is marked unmaintained.
- FTC "Bringing Dark Patterns to Light" PDF (curl 404; perplexity_fetch could not parse the PDF). Landing page only.
- KFTC 「온라인 다크패턴 자율관리 가이드라인」 full text (ftc.go.kr viewer/downloads did not respond); existence confirmed on korea.kr, type list from search-index snippet only.
- Shopify Polaris content guidelines (old URLs redirect to an API index).
- Kakao / KakaoBank / Baemin (우아한형제들): one search each. Kakao: only the Kakao Developers *documentation* style guide was found and fetched (K6); no Kakao/KakaoBank product-UI writing guide found. Baemin: first-party posts exist (https://story.baemin.com/6287/, https://techblog.woowahan.com/23836/) but none states a register or number-format rule in the indexed text; the 우아한형제들 글쓰기 가이드 is internal. Not found after one search.
- GOV.UK "Question pages" and "Error summary" component pages were not fetched individually (their rules are quoted from the validation pattern and error message pages).
- Apple HIG alerts page was read twice: once via a Perplexity-mediated extract and once from the HIG JSON; quotes match the JSON.

## All URLs consulted

GOV.UK
- https://www.gov.uk/service-manual/design/form-structure
- https://design-system.service.gov.uk/patterns/validation/
- https://design-system.service.gov.uk/components/error-message/
- https://design-system.service.gov.uk/components/button/
- https://design-system.service.gov.uk/patterns/check-answers/
- https://design-system.service.gov.uk/components/text-input/
- https://design-system.service.gov.uk/components/details/

Nielsen Norman Group
- https://www.nngroup.com/articles/response-times-3-important-limits/
- https://www.nngroup.com/articles/skeleton-screens/
- https://www.nngroup.com/articles/progress-indicators/
- https://www.nngroup.com/articles/confirmation-dialog/
- https://www.nngroup.com/articles/ok-cancel-or-cancel-ok/
- https://www.nngroup.com/articles/errors-forms-design-guidelines/
- https://www.nngroup.com/articles/horizontal-attention-leans-left/
- https://www.nngroup.com/articles/web-form-design/
- https://www.nngroup.com/articles/form-design-white-space/
- https://www.nngroup.com/articles/user-control-and-freedom/

Apple HIG (pages and their JSON data at https://developer.apple.com/tutorials/data/design/human-interface-guidelines/<page>.json)
- https://developer.apple.com/design/human-interface-guidelines/alerts
- https://developer.apple.com/design/human-interface-guidelines/writing
- https://developer.apple.com/design/human-interface-guidelines/undo-and-redo
- https://developer.apple.com/design/human-interface-guidelines/layout
- https://developer.apple.com/design/human-interface-guidelines/accessibility
- https://developer.apple.com/design/human-interface-guidelines/buttons

Material Design
- https://m3.material.io/components/dialogs/guidelines (no body)
- https://m3.material.io/components/snackbar/guidelines (stub only)
- https://m2.material.io/components/dialogs
- https://m2.material.io/components/snackbars

Microsoft
- https://learn.microsoft.com/en-us/windows/apps/design/controls/dialogs-and-flyouts/dialogs
- https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box
- https://learn.microsoft.com/en-us/windows/win32/uxguide/mess-confirm
- https://learn.microsoft.com/en-us/style-guide/capitalization
- https://learn.microsoft.com/en-us/windows/apps/design/style/writing-style

W3C WCAG 2.2
- https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- https://www.w3.org/WAI/WCAG22/Understanding/redundant-entry.html
- https://www.w3.org/WAI/WCAG22/Understanding/accessible-authentication-minimum.html
- https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html
- https://www.w3.org/WAI/WCAG22/Understanding/consistent-help.html
- https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html
- https://www.w3.org/WAI/WCAG22/Understanding/focus-appearance.html (fetched, not used)

Korean
- https://developers-apps-in-toss.toss.im/design/consumer-ux-guide
- https://toss.tech/article/21022
- https://seed-design.io/foundations/voice-and-tone
- https://seed-design.io/foundations/writing
- https://seed-design.io/docs/resources/6fcb7101e56d41b88c9c650d02e9a563 (SEED 맞춤법 가이드; page body was a stub)
- https://www.korea.kr/briefing/pressReleaseView.do?newsId=156583129
- http://www.ftc.go.kr/www/previewBbsAtchmnfl.do?key=12&fileNo=45609 (not loadable)
- https://www.ftc.go.kr/www/downloadBbsFile.do?atchmnflNo=45608 (not loadable)
- https://developers.kakao.com/docs/ko/documentation-guideline/document-style-open
- https://story.baemin.com/6287/ and https://techblog.woowahan.com/23836/ (search results only; not fetched)

Dark patterns
- https://www.edpb.europa.eu/system/files/2023-02/edpb_03-2022_guidelines_on_deceptive_design_patterns_in_social_media_platform_interfaces_v2_en_0.pdf
- https://www.ftc.gov/reports/bringing-dark-patterns-light (landing only)
- https://www.ftc.gov/system/files/ftc_gov/pdf/P214800%20Dark%20Patterns%20Report%209.14.2022%20-%20FINAL.pdf (404 to curl; unparseable via perplexity_fetch)

Qt
- Qt 6.12 docs, qdialogbuttonbox.html (via the Qt documentation tool)

Performance / voice / motion
- https://blog.superhuman.com/superhuman-is-built-for-speed/
- https://linear.app/now/rebuilding-delta-sync-read-path
- https://support.google.com/mail/answer/2819488?hl=en
- https://styleguide.mailchimp.com/voice-and-tone/
- https://atlassian.design/foundations/content/voice-tone
- https://polaris-react.shopify.com/content/voice-and-tone and /content/actionable-language (redirected; no content)
- https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
