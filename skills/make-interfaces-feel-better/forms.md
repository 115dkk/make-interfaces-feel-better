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
- **On the web, name what each field is for, so the browser and the password
  manager can fill it.** Fields that ask about the user carry the matching
  `autocomplete` value (`name`, `email`, `tel`, `street-address`), which WCAG
  2.1 requires at level AA
  ([1.3.5 Identify Input Purpose](https://www.w3.org/WAI/WCAG21/Understanding/identify-input-purpose.html)).
  A one-time code field takes `one-time-code`, so the phone can fill it from
  the message.

## Keep the Submit Button Enabled

A disabled submit button says that something is missing without saying what,
and its faint contrast is hard to read. GOV.UK: "Disabled buttons have poor
contrast and can confuse some users, so avoid them if possible"
([Button](https://design-system.service.gov.uk/components/button/)). The
Windows guidelines open with "Don't disable commit buttons" and allow it only
where the reason is easy to work out, such as "a single, empty text box that
requires any input"
([Dialog Boxes](https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box)).

- **Leave the submit or commit button enabled and check on press.** Move focus
  to the first problem and say what is missing next to each field (see
  [write.md](write.md#errors-are-instructions)).
- **Disable it only where the reason is plain at a glance:** a single empty
  field that needs input, or, on Windows, a commit button that would ask for
  elevation before anything has changed.
- **Stop a second submission by ignoring the repeated press while the action
  runs,** not by disabling the button, which drops keyboard focus. GOV.UK's
  button offers this as `data-prevent-double-click`. Change the label
  (`저장 중`) only if the wait passes about a second (see
  [animations.md](animations.md#loading-indicators-follow-the-wait)).
- **Material 2's confirmation dialog,** which asks the user to pick one
  option, disables its confirming button until a choice is made
  ([Dialogs](https://m2.material.io/components/dialogs)). Follow it there,
  not on forms.
- **This section is about submit and commit buttons.** Menu and toolbar
  commands with nothing to act on, such as Undo with no history or Paste with
  an empty clipboard, dim as the platform does.

## Checklist

- [ ] Nothing entered earlier in the same process is asked for again; earlier
  answers are prefilled or offered for reuse
- [ ] Going back through a wizard keeps what was entered
- [ ] On the web, fields about the user carry the matching `autocomplete`
  value
- [ ] Submit and commit buttons stay enabled and report what is missing on
  press, unless the reason is plain at a glance; a repeated press is ignored
  instead of disabling the button
