# Forms

Rules for screens that collect input: sign-up and checkout flows, setup
wizards, settings forms, any dialog with fields. Toolkit-agnostic.

Other form rules live with their topic: where labels go
([layout.md](layout.md)), when to check an entry and how to word the error
([write.md](write.md#errors-are-instructions)), paste in code and password
fields and consent prompts ([interruptions.md](interruptions.md)).

## Ask Once

A person who has already given an answer in this process does not type it
again.

- **Carry earlier answers forward.** Prefill the field, or offer to reuse what
  was entered ("Billing address is the same as shipping address"). WCAG 2.2
  makes this a requirement within one process, and does not count the
  browser's own autocomplete as meeting it
  ([3.3.7 Redundant Entry](https://www.w3.org/WAI/WCAG22/Understanding/redundant-entry.html)).
  Its exceptions are re-entry that is essential to the task, re-entry needed
  for security, and information that is no longer valid.
- **Going back keeps what was entered.** A wizard that clears a step when the
  user steps back makes them answer twice.
- **Name what each field is for, so the browser and the password manager can
  fill it.** Fields that ask about the user carry the matching `autocomplete`
  value (`name`, `email`, `tel`, `street-address`, `one-time-code`), which
  WCAG 2.1 requires at level AA
  ([1.3.5 Identify Input Purpose](https://www.w3.org/WAI/WCAG21/Understanding/identify-input-purpose.html)).

## Keep the Submit Button Enabled

A disabled submit button says that something is missing without saying what,
and its faint contrast is hard to read. GOV.UK: "Disabled buttons have poor
contrast and can confuse some users, so avoid them if possible"
([Button](https://design-system.service.gov.uk/components/button/)). The
Windows guidelines: "Don't disable commit buttons."

- **Leave the button enabled and check on press.** Move focus to the first
  problem and say what is missing next to each field (see
  [write.md](write.md#errors-are-instructions)).
- **Disable a button only while its own action is running,** to stop a second
  submission, and say so on the button (`저장 중`).
- **The common exception is a Material choice dialog,** which disables its
  confirming button until a choice is made. Follow it there, not on forms.

## Checklist

- [ ] Nothing entered earlier in the same process is asked for again; earlier
  answers are prefilled or offered for reuse
- [ ] Going back through a wizard keeps what was entered
- [ ] Fields about the user carry the matching `autocomplete` value
- [ ] Submit buttons stay enabled and report what is missing on press;
  a button is disabled only while its own action runs
