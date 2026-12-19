# Layout

Where things sit relative to each other: how far a control is from its label,
how wide a row may grow, and what belongs at the far end of it. Toolkit-agnostic,
with Qt notes at the end.

## Keep Things Near What They Belong To

A control far from its label, a value far from its name, a button far from the
field the user just filled: each makes the reader's eyes, and the pointer, cross
empty space to connect two things that belong together. The layout sets the
reader an eye exercise nobody asked for, every time they read the row.

On a wide screen the cost grows, because attention thins out toward the far end.
In Nielsen Norman Group's 2017 eyetracking study on a 1920px screen, 80% of
fixations fell on the left half of the page, and a monitor 900px wider than in
their 2010 study had moved the peak of attention only about 200px to the right
([Horizontal Attention Leans Left](https://www.nngroup.com/articles/horizontal-attention-leans-left/)).
In a small eyetracking test of form layouts, the eye took about 500ms to travel from a left-aligned label to
a field far from it, and about 50ms from a label placed above the field
([Label Placement in Forms](https://www.uxmatters.com/mt/archives/2006/07/label-placement-in-forms.php)).

- **Do not push a value, a primary action or a frequently used control to
  the trailing edge of a wide container.** Keep it within reach of its label: cap the width of label and
  control rows at about `600px` (the default clamp of GNOME's preference pages,
  and the width beyond which the Win32 guidelines call control panel pages
  unwieldy), put the label above, or right-align the labels against
  left-aligned controls so the two meet in the middle. Windows' settings
  guidance caps its pages at about 1000 to 1100px with the control at the
  card's far edge; that is a ceiling, and this one is lower on purpose.
- **The usual cause is a full-width row with the space in the middle:**
  `justify-content: space-between`, `margin-left: auto`, a spacer or a stretch
  between the label and its control. In a 390px phone row the trailing switch
  is a glance away from its label; in a maximised desktop window the same row
  puts it most of the screen away. A pattern copied from a phone layout needs the
  phone's width cap to come with it.
- **A container does not grow just because the window did.** A settings page, a
  form, a key and value card or a dialog keeps a maximum width and lets the
  margin take the rest. Content that reads across, such as a table with many
  columns, a timeline or a canvas, may use the width; a table still sizes its
  columns to their content instead of stretching each row's values apart.
- **In forms, the label goes above the field** where there is vertical room. If
  labels sit beside the fields, keep each one close to its field: align the
  labels toward the fields, or keep a column of left-aligned labels no wider
  than its longest label. Labels with the fields far to their right are the
  slowest arrangement to read.

## The Trailing Edge Is for the Rarely Needed and the Conventional

The far end of a row is where the reader looks least. That makes it the right
place for what they seldom need, and the wrong place for anything they act on
often.

- **Secondary and rarely used items may go there:** an overflow menu, a
  disclosure chevron, a timestamp, a secondary action on a list row.
- **Platform conventions go wherever the platform puts them, on either side.**
  Window controls sit at the right on Windows and at the top left on macOS.
  Dialog commit buttons follow the platform's order: Windows right-aligns the
  group with the affirmative button first, macOS and GNOME put the affirmative
  button last. Use the toolkit's button box instead of placing them by hand.
- **Numbers in a table column align right** (or on the decimal point) so the
  digits line up for comparison. That is alignment inside a column, not a value
  pushed away from its label.
- **Never park the primary action, a frequently used control or a status the
  reader must see** at the far end because the space happened to be there.
- **Write the layout in leading and trailing terms, not left and right.** In
  right-to-left locales the layout mirrors, and so does every rule here.

## Sticky Chrome Never Covers the Focus

A sticky header or footer, a cookie banner, a toast or a floating panel sits
over the content. When keyboard focus moves to a control underneath it, that
control must still be visible. WCAG 2.2 fails a page where content the author
added hides the focused control entirely
([2.4.11 Focus Not Obscured](https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html)).

- **Reserve the sticky chrome's height in the scroll.** On the web, set
  `scroll-padding-top` and `scroll-padding-bottom` on the element that
  scrolls (`html` when the whole page scrolls; on `body` it has no effect) to
  the height of the sticky header and footer, so moving focus or jumping
  to an anchor scrolls the element clear of them.
- **A banner that stays takes its own space.** A cookie banner or notice that
  remains on screen pushes the content instead of floating over the controls
  a person may tab to. A toast without controls sits where no control is, or
  leaves with the next focus move; a toast with an Undo stays clear of other
  controls and stays reachable by keyboard while it is shown.
- **Qt:** when focus moves to a widget inside a `QScrollArea`, call
  `ensureWidgetVisible(widget, xmargin, ymargin)` with a vertical margin at
  least as tall as anything pinned over the viewport. The default margin is
  50px.

## Qt

- **QFormLayout follows the platform's form style.** The macOS style
  right-aligns labels, keeps fields at their size hint and centres the form;
  the Windows and GNOME styles left-align labels and let expanding fields grow
  to the window's width. On a resizable window, cap the width of the widget
  that holds the form, set `setFieldGrowthPolicy(QFormLayout::FieldsStayAtSizeHint)`,
  or put labels above with `setRowWrapPolicy(QFormLayout::WrapAllRows)`.
- **A settings row built as a `QHBoxLayout` of label, `addStretch()` and
  switch** is the Qt form of `space-between`. Inside a widget that fills a wide
  window it puts the switch at the far edge. Cap the width of the column that
  holds these rows.
- **QDialogButtonBox lays out standard buttons in the order of the current
  style.** Add OK, Cancel and the rest to it by role instead of placing them in
  a `QHBoxLayout` yourself. A dialog that only dismisses gets the Close role,
  labelled 닫기 in Korean, not Cancel (see [write.md](write.md#korean-register)).

## Checklist

- [ ] No value, primary action or frequently used control sits at the trailing
  edge of a row wider than about `600px`; label and control rows are capped, stacked, or use
  right-aligned labels
- [ ] No full-width `space-between`, `margin-left: auto` or stretch separates a
  label from its control in a desktop-width container
- [ ] Settings pages, forms, cards and dialogs keep a maximum width as the
  window grows
- [ ] Form labels sit above their fields, or beside them and close to them
- [ ] The trailing edge holds only secondary items and platform conventions
- [ ] Dialog buttons come from the toolkit's button box, in platform order
- [ ] Layout is written in leading and trailing terms so it mirrors in
  right-to-left locales
- [ ] Qt: forms on resizable windows cap their width or keep fields at their
  size hint
- [ ] No sticky header, footer, banner or toast hides the control that has
  keyboard focus
