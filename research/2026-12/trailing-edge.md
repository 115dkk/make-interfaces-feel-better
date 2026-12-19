# Research notes: proposed rule "don't casually push things to the right (trailing edge)"

Researched 2026-12-19. Quotes are verbatim from pages fetched in this session unless marked
"(search snippet)" or "(as reported by …)". Whitespace artifacts from HTML-to-text extraction
were normalised; words were not changed.

Framing used for every verdict: does the evidence support "don't put things on the **side**"
(literal wording), or "don't put a **gap** between a thing and what it belongs to / don't
stretch content wide"? Almost all of the evidence supports the second, narrower reading.

---

## 1. Eye-tracking / reading evidence

### 1a. NN/g "Horizontal Attention Leans Left" — original 2010 study
URL: https://www.nngroup.com/articles/horizontal-attention-original-research/ (Jakob Nielsen, April 5, 2010)
- "Web users spend 69% of their time viewing the left half of the page and 30% viewing the right half."
- "Left half of screen: 69% of viewing time / Right half of screen: 30% of viewing time / The remaining 1% of viewing time was spent to the right of the initially-visible 1,024 pixels."
- Monitor: "Our study used a 1024×768 monitor."
- "the most attention around 300–500 pixels."
- Recommendations: "Keep navigation all the way to the left." … "The most important stuff should be showcased between one-third and halfway across the page." … "Keep secondary content to the right. It won't be seen as much here, but that's okay — not everything can get top billing, and you need a place to put less-important material."
- Codependency caveat: "The dominant layout pattern and the dominant viewing pattern have obviously evolved in a codependency"; "If you place important stuff in the right margin, then those (fewer) users who happen to spot this info will spend more time fixating on the area than is typically the case."
- RTL: "Our usability studies in countries that read right-to-left found the same general pattern of increased attention to a line's beginning. Obviously, in those languages, the beginning would be the right side of the text."

### 1b. NN/g "Horizontal Attention Leans Left" — 2017 update (latest; no 2018+ update found)
URL: https://www.nngroup.com/articles/horizontal-attention-leans-left/ (Therese Fessenden, October 22, 2017)
- "Web users spend 80% of their time viewing the left half of the page and 20% viewing the right half."
- Method: "more than 120 participants completing open-ended, web-related tasks … over 130,000 eye fixations"; "For this round, we used a 1920×1080 monitor, which stretched viewing patterns toward the right."
- "80% of the fixations fell on the left half of the screen (even more than our previous finding of 69%)."
- Peak shift: "In 2010, the peak of the fixation distribution was around 400 pixels from the left edge of the screen, whereas now it's about 600 pixels from the left. Thus, a 900-pixel increase in screen width has only shifted users' peak attention about 200 pixels to the right." ← directly relevant to wide desktop rows.
- SERPs: "almost all fixations (94%) fell on the left side of the page, and 60% those fixations can be isolated to the leftmost 400px."
- Width-controlled: "81% fixations fall in the left half of this region on SERPs vs. 80% on general-web pages."
- "many of the rightmost fixations can be attributed to searching for the (vertical) scrollbar."
- "Keep secondary content to the right. It won't be seen as much here, but that's okay"
- Codependency: "Layouts and viewing patterns are codependent"; "If we all woke up tomorrow in a world where all sites place navigation on the right, users would notice and would be forced to change their viewing patterns to adapt to this new world."
- Note: "many current desktop layouts waste available screen real estate instead of increasing user productivity by designing for it." (NN/g dislikes empty gutters — a limit on "just make it narrow".)
- Later-update check: a site-restricted search found no 2024–2026 replacement; the 2017 article is current.

### 1c. F-pattern
URL: https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content/ (Kara Pernice, Nov 12, 2017; last reviewed Aug 19, 2026)
- "First few words on the left of each line of text receive more fixations than subsequent words on the same line."
- Scope limit: "The F-shaped pattern applies to users' reading of the content area of the web page."
- "Scanning on the web does not always take the shape of an F."; "The F-pattern is negative for users and businesses."; "Good design can prevent F-shape scanning."
- Conditions: people scan in an F when the page has "a 'wall of text'", "The user is trying to be most efficient", and "The user is not so committed".
- RTL: "in right-to-left languages such as Arabic, people read in a flipped F-shaped pattern".

### 1d. Matteo Penzo, "Label Placement in Forms", UXmatters, July 12, 2006
URL: https://www.uxmatters.com/mt/archives/2006/07/label-placement-in-forms.php
- Setup caveat: "Please note that our ad-hoc test setup didn't resemble real-world conditions." Subjects: "both expert users—primarily designers and programmers, but also some usability experts—and novice users." No sample size or statistics reported in the article.
- Test 1, left-aligned labels left of fields: "a medium saccade duration of 500ms (milliseconds) was typical, which is quite long, showing that users were experiencing heavy cognitive loading." … "excessive distances between some labels and their input fields forced users unnecessarily to take more time to interact visually with the form."
- Test 2, right-aligned labels left of fields: "the right alignment of the labels reduced the overall number of fixations by nearly half … Also, the form completion times were cut nearly in half." … "the saccade times between the labels and the input fields were only about 170ms for expert users and 240ms for novice users."
- Test 3, labels above fields: "we knew that the nearer a label is to its input field, the more quickly users could move from the label to the input field." … "we measured shorter saccade times of just 50ms".
- Test 4, bold labels above: "an almost sixty-percent increase in saccade time … from 50ms without bold labels to 80ms with bold labels".
- Conclusions: "Placing a label above an input field works better in most cases, because users aren't forced to look separately at the label and the input field." / "In most cases, when placing labels to the left of input fields, using left-aligned labels imposes a heavy cognitive workload on users. Placing labels above input fields is preferable, but if you choose to place them to the left of input fields, at least make them right aligned."
- Penzo in comments (July 13, 2006): "it's a starting point, not the conclusion."
- KEY for the rule: right-aligned labels win **because they close the gap**, i.e. the label moves right toward its field. The finding is about label–field distance, not about a side of the screen.

### 1e. Luke Wroblewski, "Top, Right or Left Aligned Form Labels", April 2, 2007
URL: https://www.lukew.com/ff/entry.asp?504
- "Top-aligned labels tend to reduce completion times … the most for familiar data … because they only require a single eye fixation to take in both input label & field."
- "Right-aligned are a bit slower to complete but require less vertical screen space. … Right-aligned labels also don't work well when people need to scan a set of labels to see what is required as a left rag text impedes readability."
- "Left-aligned forms are the slowest of the three to complete because of the number of eye fixations they require to parse. However, for forms with lots of optional fields or unfamiliar data (like preferences dialogs or advanced settings), they allow users to effectively scan labels."
- "The eyetracking data referenced here is from Matteo Penzo's article on UXmatters".

### 1f. Das, McEwan & Douglas (NordiCHI 2008)
URL: https://napier-repository.worktribe.com/output/232426/using-eye-tracking-to-evaluate-label-alignment-in-online-forms (fetched via Wayback capture 2024-07-09); DOI https://doi.org/10.1145/1463160.1463217
- Abstract: "with a small sample of UK university-educated users. The results unexpectedly contradict Wroblewski, and recommend right-aligned labels, at least in the context of forms with multiple columns."
- Full PDF not retrieved (Cloudflare challenge) — see "unverified".

### 1f-bis. Luke Wroblewski with Etre, "Primary & Secondary Actions in Web Forms", August 27, 2007
URL: https://www.lukew.com/ff/entry.asp?571 — the one study found that tests button placement relative to the fields directly.
- "People accomplished their task perfectly when using five of the six designs. Option A, B, C, D and F achieved success rates of 100% … They also saw comparable task completion times and received similarly high satisfaction ratings."
- "we tested six variations on 23 people using eye-tracking and usability metrics."
- "Option A, B, and C were the three most effective designs. These prototypes shared a common characteristic: all presented their "Submit" and "Cancel" options on the left-hand side of the page. This suggests that left-alignment of these two options is the best design choice – especially when the form controls above are also left aligned. Placing the "Submit" and "Cancel" buttons on the left meant that people's eyes had less distance to travel."
- Option F (buttons not under the fields): "We believe that this was because they expected the two buttons to be left-aligned (i.e. to appear directly below the last form field on the page) and upon finding that this wasn't the case, had to search around to find them."
- "Aligning inputs and actions with a strong vertical axis clearly communicates how to go about completing a form."
- Option E (a different button placement; layout shown only in images): "Six people mistakenly clicked on the "Cancel" button … People, as a whole, were around six seconds slower when using this design than they were when using Option B".
- Caveat from the author: "An element of preconditioning may also have had a bearing here as in all of the other designs we tested the "Submit" button was displayed to the left of the "Cancel" button."
- Scope: web forms in a page, not dialogs (dialogs follow platform order, item 4g).

### 1g. Windows (Win32) UX guidelines — labels and eye movement
URL: https://learn.microsoft.com/en-us/windows/win32/uxguide/vis-layout
- "The overall goal is to reduce the amount of eye movement required to find what users are likely looking for, but the nature of the controls and what users are looking for depends on the context."
- Right-justified labels: "This style is the easiest to read horizontally to associate the labels with their controls, but it is hard to scan the labels vertically".
- "Place UI elements that initiate a task in the upper-left corner or upper-center. Place UI elements that complete a task in the lower-right corner."
- "The upper-left corner is the natural focal point for most windows."

**Verdict, item 1:** FOR (moderate) on the narrow reading. Attention is concentrated on the leading
half, and widening the screen by 900 px moved the attention peak only ~200 px — so a control pushed
to the far edge of a wide row sits where people look least. Label–control distance measurably costs
fixation time (Penzo). LIMITS: NN/g data is page-level web content viewing, explicitly codependent
with convention, and NN/g itself endorses the right side for secondary material. Penzo is a small,
unreported-N, artificial study whose win for right-aligned labels comes from *reducing the gap*, which
actually argues against a literal "avoid the right" wording. LukeW notes left-aligned labels are better
for scanning preference-style forms. Nothing here measures settings rows specifically. The
LukeW/Etre study (n=23) is the most direct support for keeping form buttons aligned with the fields:
five of six designs had 100% success with comparable times; the left-aligned designs won on fixation
efficiency; the article does not say the slower layouts were right-aligned; the author flags
preconditioning.

---

## 2. Motor evidence (Fitts's law, pointer travel)

### 2a. NN/g, "Fitts's Law and Its Applications in UX" (Raluca Budiu, July 31, 2022)
URL: https://www.nngroup.com/articles/fitts-law/
- "The bigger the distance to the target, the longer it will take for the pointer to move to it. In other words, closer targets are faster to acquire."
- Limit (logarithmic): "So, if something is twice as far away, it takes longer to reach it, but not twice as long."
- Screen edges: "the screen edges act as natural walls for the cursor … in order to reach a target placed on the edge of the screen, the user doesn't have to slow down as much" — but only "as long as the interaction is mouse-driven"; for touch, "it actually takes longer to hit targets placed around the edges".
- Distance: "some contextual menus show the associated options in a bottom sheet that appears far away from the menu label. This design is suboptimal, since it forces the users to waste movement time. Ideally, the options should appear close to the label."

### 2b. Bruce Tognazzini, "A Quiz Designed to Give You Fitts" (AskTog)
URL: https://www.asktog.com/columns/022DesignedToGiveFitts.html
- "Having to hit a pixel two pixels in from the screen edge takes much longer than hitting the edge itself. Use that edge. It is your friend."
- "The prime pixel is located at the current location of the mouse pointer. … This pixel requires zero travel".
- Corners: "These magic pixels are the four corners of the screen."
- Relevance: a toggle at the right edge of a *content card* is not on a screen edge, so it gets the distance cost without the edge benefit. Window caption buttons on a maximised window *are* in a screen corner — one reason that convention is defensible.

### 2c. NN/g, "Closeness of Actions and Objects in GUI Design" (Jakob Nielsen, March 7, 2010)
URL: https://www.nngroup.com/articles/closeness-of-actions-and-objects-gui/
- "Users overlook features if the GUI elements (such as buttons and checkboxes) are too far away from the objects they act on."
- iTunes: "At the very bottom of the screen is a button labeled 1 Update Available … for several months, I didn't notice this button because the action is simply too far removed from the objects it applies to."
- Wide windows: "the usability problem might not have seemed so bad in Apple's own testing: If the tests used a smaller window, the button would have been closer to the icons and less likely to be overlooked".
- "(Sadly, the dialog area's Done button might as well be in Siberia.)"

### 2d. Windows Win32 layout — window size and Fitts
URL: https://learn.microsoft.com/en-us/windows/win32/uxguide/vis-layout
- "use too much space and a window feels heavy and wasteful, and even difficult to use based on Fitts' Law."

### 2e. Android large-screen guidance
URL: https://developer.android.com/guide/topics/large-screens/user-interface
- "Position context menus and other element‑related pop‑ups adjacent to the element the user selected, not centered on screen."

### 2f. LukeW/Etre form-actions study (see 1f-bis)
- "Placing the "Submit" and "Cancel" buttons on the left meant that people's eyes had less distance to travel." (eye travel, n=23, not pointer travel)

### 2g. Large-display pointing literature (searched; not applicable to desktop rows)
- Bezerianos & Balakrishnan, "The Vacuum: Facilitating the Manipulation of Distant Objects", CHI 2005, https://www.dgp.toronto.edu/~ravin/papers/chi2005_vacuum.pdf : about "data on wall-sized displays [that] often reside farther away, or in an unreachable location" — wall displays and direct touch, not a desktop settings row. No desktop wide-row pointing study was found.

**Verdict, item 2:** FOR (weak–moderate). Distance costs time, but logarithmically, so the motor
penalty of a far-right toggle is small per click; the bigger, better-documented cost is *being
overlooked* (Nielsen 2c). Mouse-only: no motor argument applies to touch or keyboard. I found no
controlled study specifically measuring far-edge controls on wide desktop rows (see unverified).

---

## 3. Gestalt proximity, wide rows, large gaps

### 3a. NN/g, "Proximity Principle in Visual Design" (Aurora Harley, Aug 2, 2020)
URL: https://www.nngroup.com/articles/gestalt-proximity/
- "Design elements near each other are perceived as related, while elements spaced apart are perceived as belonging to separate groups."
- "Proximity is one of the most important grouping principles and can overpower competing visual cues such as similarity of color or shape."
- "Because elements separated by whitespace are perceived as being less related, far-away items can be easily overlooked by task-focused users who expect all relevant information and interactive elements to be placed close together."
- Forms: "a minimal amount of spacing between a top-aligned label and its corresponding form field makes that relationship apparent compared to a larger margin before the next label-field pair."
- Responsive: "Scaling down to smaller devices can minimize the space between elements or can push elements farther apart, destroying grouping relationships."

### 3b. Refactoring UI (Adam Wathan & Steve Schoger), chapter "You don't have to fill the whole screen"
- Chapter title confirmed on the official TOC: https://refactoringui.com/ ("You don't have to fill the whole screen65").
- Body text (search snippet; consistent across several indexed copies of the book, not fetched from an official page): "But just because you have the space, doesn't mean you need to use it. If you only need 600px, use 600px. Spreading things out or making things unnecessarily wide just makes an interface harder to interpret, while a little extra space around the edges never hurt anyone." / "You don't need to make everything full-width just because something else (like your navigation) is full-width."

### 3c. Richard Rutter, "Web Typography: Designing Tables to be Read, Not Looked At", A List Apart
URL: https://alistapart.com/article/web-typography-tables/
- "Don't stretch tables … while a table spread across the screen might look preferable from a distance, on closer inspection it will be harder to read as the data will be unnecessarily separated."
- "Some table cells will be too wide, leaving the data lost and detached from its neighbours."
- "Table columns should be sized according to the data they contain."
- Also: "Avoid zebra striping, tints and fills, and any other backgrounds." (Rutter's opinion)

### 3d. Jessica Enders, "Zebra Striping: Does it Really Help?", A List Apart (May 2008)
URL: https://alistapart.com/article/zebrastripingdoesithelp/
- "there were no statistically significant difference in accuracy between striped answers and plain answers."
- "This experiment yielded no evidence that zebra striping consistently improves the accuracy or speed of tasks."
- Preference: "the greatest proportion of participants preferred zebra striping (46%), but a significant portion had no preference at all (33%)."
- Implication: striping is a weak fix for wide label–value rows; narrowing is better supported.

### 3e. Row hover as a mitigation (Material Design 1 archive, data tables)
URL: https://material.io/archive/guidelines/components/data-tables.html
- "Row hover (Desktop) Display a background in a table row if a user hovers over any part of that row."

### 3f. Vidit Bhargava, "Redesigning the macOS Ventura Form Layout" (Jan 11, 2023; fetched directly; also quoted by Tsai)
URL: https://blog.viditb.com/redesigning-the-macos-ventura-form-layout/
- "it's got a couple of glaring of issues when used in wide width situation: There's too much space between the title and value. This makes reading the values veery difficult."
- "If the form design goes back to the center equalise format that's been in use in macOS X since day 1. The center equalise process, solves the issue of tracking values very elegantly, and overall offers a much more readable UI."
- "it's affecting critical apps like System Settings and Print Dialogues."

### 3g. Leader lines
- Wikipedia, https://en.wikipedia.org/wiki/Leader_(typography) : "A leader in typography is a series of characters, usually lines of dots or dashes, that are used as a visual aid to connect items on a page that might be separated by considerable horizontal distance."
- This is a definition of the convention (tables of contents), not evidence that it helps in UI rows. No study or design-system guidance recommending leaders for wide label–value rows was found.

**Verdict, item 3:** FOR (strong) on the gap reading. Proximity is the best-supported principle in
this whole question; "far-away items can be easily overlooked"; stretching tables/lists separates
data. Zebra striping has no measured accuracy/speed benefit (one study). Leader lines: no evidence
found (see unverified).

---

## 4. Platform guidance

### 4a. Apple Human Interface Guidelines, 2008 edition (PDF mirror at acko.net; © Apple, dated 2008-06-09)
URL: https://acko.net/files/zoomer/apple-hig-2008.pdf (mirror of Apple's retired HIG; Apple's archive URLs now redirect)
- "This window provides a good example of a center-equalized layout. Center equalization simply means that the visual weight is balanced on the right and left side of the content area. It does not mean center justification".
- "In Mac OS X, content should always be center-equalized in windows and panes."
- "Note that the colons for the main category labels are right-aligned, whereas the checkboxes and radio buttons are left-aligned. Right-alignment of the labels makes it easier to see the relationship between each label and the controls it describes."
- Figure 16-3 callouts: "Right-align labels and label colons" / "Left-align stacked items".
- Toolbars: "Place the items that should have the highest visibility in the left end of the toolbar. For example, one good design is to place more frequently used toolbar items to the left of less frequently used items."
- Dialog buttons: "The rightmost button in the dialog, the action button, is the button that confirms the alert message text." / "Always put the action button in the bottom-right corner of the alert."
- Third-party restatement (not Apple): Mario Guzmán, "Layout Guidelines", https://marioaguzman.github.io/design/layoutguidelines — "In macOS, content should always be center-equalized in windows and panes."

### 4b. Current Apple HIG
- Layout, https://developer.apple.com/design/human-interface-guidelines/layout (.md fetched): "People often start by viewing content in reading order — that is, from top to bottom and from the leading to trailing side — so place the most important items near the top and leading side of the window or display."
- Toggles, https://developer.apple.com/design/human-interface-guidelines/toggles: "Use the switch toggle style only in a list row." (under the "iOS, iPadOS" heading) / macOS: "Prefer a switch for settings that you want to emphasize." / "Within a grouped form, consider using a mini switch to control the setting in a single row." (Apple's current endorsement of the trailing-switch row on the Mac — counter-evidence to a ban) / "In general, don't replace a checkbox with a switch." / "Typically, a checkbox includes a title on its trailing side." ← a checkbox keeps label and control adjacent.
- Alerts, https://developer.apple.com/design/human-interface-guidelines/alerts: "Always place the default button on the trailing side of a row or at the top of a stack. Cancel buttons are typically on the leading side of a row".
- Toolbars, https://developer.apple.com/design/human-interface-guidelines/toolbars: "The trailing edge contains important items that need to remain available, buttons that open nearby inspectors, an optional search field, and the More menu … It also includes a primary action like Done when one exists." / "Only specify one primary action, and put it on the trailing side of the toolbar."
- Lists, https://developer.apple.com/design/human-interface-guidelines/lists-and-tables: disclosure indicators and info buttons sit "at the trailing end of the row" (image alt text); "both the index and elements like disclosure indicators appear on the trailing side of a list".

### 4c. Critique of macOS Ventura System Settings (iOS-style rows, toggles at far right)
- John Voorhees, MacStories Ventura review, https://www.macstories.net/stories/macos-ventura-the-macstories-review/8/ : "System Settings improved over the summer, but a tall narrow window that can't be resized horizontally is hard to use." / "I understand why expanding System Settings horizontally isn't a great option. The use of left-aligned setting descriptions and right-aligned toggles and other controls would be hard to track visually if the window was stretched out too far horizontally, but that's a reason not to use a design that's so closely tied to iOS and iPadOS in the first place, not an excuse to prevent standard window resizing."
- Michael Tsai, https://mjtsai.com/blog/2023/06/01/centering-the-macos-ventura-form-layout/ : "The design where the control and its label are as far from each other as possible makes a lot more sense on a narrow phone screen that's in portrait orientation. There, they're not actually that far apart, and it makes everything line up." Federighi's denial that iOS was the source is "as reported by Tsai" (link to MacRumors).
- Note the mitigation Apple chose: System Settings cannot be widened (Voorhees) — i.e. Apple capped width instead of moving the controls.

### 4d. GNOME HIG / libadwaita
- Boxed lists, https://developer.gnome.org/hig/patterns/containers/boxed-lists.html : "Rows that include controls should generally just have one, and should have a maximum of two. When there is a control, clicking the list background should trigger the control." / "Lists should have a minimum and maximum width, in order to support adaptive scaling." / "Switch rows include a title, subtitle, and a switch" / navigation rows "should have a go-next-symbolic arrow placed at the end".
- AdwClamp, https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/property.Clamp.maximum-size.html : "The maximum size allocated to the child. … Default value 600". Source check (GitHub mirror of libadwaita, adw-clamp.c): maximum-size default 600, tightening-threshold default 400.
- AdwPreferencesPage template (https://raw.githubusercontent.com/GNOME/libadwaita/main/src/adw-preferences-page.ui) wraps its content in `<object class="AdwClamp">` with no maximum-size override in the .ui; adw-preferences-page.c (downloaded, 23,908 bytes, 875 lines) contains no "clamp" or "maximum" string → preference rows are capped at ~600 px by default.
- Clicking anywhere on the row toggles the control → the label is part of the target, which removes the motor cost (not the visual-tracking cost).

### 4e. Windows 11 / WinUI settings
- "Guidelines for app settings", https://learn.microsoft.com/en-us/windows/apps/design/app-settings/guidelines-for-app-settings (ms.date 2026-12-16): "Use a scrollable layout with a constrained max width (around 1000–1100 px) so content remains readable on wide displays." / SettingsCard and SettingsExpander "provide a consistent, accessible layout with a header, description, icon, and an action control aligned to the right side of the card."
- SettingsCard docs, https://learn.microsoft.com/en-us/dotnet/communitytoolkit/windows/settingscontrols/settingscard : "When resizing a SettingsCard, the Content will wrap vertically. You can override this breakpoint by setting the SettingsCardWrapThreshold resource." Sample sets `SettingsCardWrapThreshold` 800 and `SettingsCardWrapNoIconThreshold` 600.
- Win32 layout, https://learn.microsoft.com/en-us/windows/win32/uxguide/vis-layout : "windows can be stretched too wide. For example, many control panel pages become unwieldy when the content is wider than 600 relative pixels. In this case, it's better not to resize the content area beyond this maximum width or change the content's origin as the window is resized larger. Instead, keep a maximum width and a fixed upper-left origin."
- COUNTER-EVIDENCE: Microsoft's current guidance still endorses label-left / control-right at up to ~1000–1100 px. That is a far bigger gap than Apple (~fixed narrow window) or GNOME (600). The rule cannot claim platform consensus against right-aligned controls, only consensus for *some* width cap.

### 4f. Material Design
- M1 archive, lists controls, https://material.io/archive/guidelines/components/lists-controls.html : "States and primary actions are placed on the left side of a list tile. Secondary actions and info are placed on the right side of the tile." / "Distinguishing elements of list tiles need to be on the left for left-to-right interfaces, and vice versa." / "Switch Type: secondary action Separate target".
- M3 lists guidelines, https://m3.material.io/components/lists/guidelines (search snippet; page needs JavaScript): "Place secondary actions, like a bookmark or menu, in the trailing position." / "Adapt the width of the list container based on a line's length, or by switching to a multi-column layout." / "Lists should extend edge-to-edge in compact windows."
- M3 breakpoints, https://m3.material.io/foundations/layout/breakpoints (search snippet): "Across all breakpoints, adjust margins and type styles to keep text between 40–60 characters per line."
- Android large screens, https://developer.android.com/guide/topics/large-screens/user-interface : "Constrain the width of buttons, cards, and text fields that are full width on small displays to a functionally appropriate size on large displays. Don't let dialog boxes and other modal windows fill the entire display."

### 4g. Dialog button order by platform
- Windows Win32, https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box : "Right-align commit buttons in a single row across the bottom of the dialog box … Do this even if there is a single commit button (such as OK)." Order: "OK/[Do it]/Yes [Don't do it]/No Cancel Apply (if present) Help (if present)" → primary on the LEFT of the right-aligned group.
- WinUI ContentDialog, https://learn.microsoft.com/en-us/windows/apps/design/controls/dialogs-and-flyouts/dialogs : "CloseButton … Appears as the rightmost button. PrimaryButton … Appears as the leftmost button." / "the affirmation button should be on the left (the primary button) and the cancel button (the secondary button) should be on the right."
- macOS: rightmost = action button (2008 HIG, 4a); current HIG: default button "on the trailing side".
- GNOME, https://developer.gnome.org/hig/patterns/feedback/dialogs.html : "Always ensure that the cancel button appears first, before the affirmative button. In left-to-right locales, this is on the left."
- Material 1 archive, https://material.io/archive/guidelines/components/dialogs.html : "Affirmative actions are placed on the right side and continue the process." … "Dismissive actions are placed directly to the left of affirmative actions".
- NN/g, "OK-Cancel or Cancel-OK?" (Nielsen, May 26, 2008), https://www.nngroup.com/articles/ok-cancel-or-cancel-ok/ : "Following platform conventions is more important than optimizing an individual dialog box." / "it often doesn't matter what you do. Either choice has good arguments in its favor".

**Verdict, item 4:** MIXED → supports a width cap, not a side ban. Old Apple guidance (right-aligned
labels, left-aligned controls, center-equalized) is the clearest platform statement against a big
label–control gap. Every modern platform that puts switches on the trailing edge (Apple grouped
forms, GNOME boxed lists, WinUI SettingsCard, Material lists) pairs it with a page-level width cap
or a fixed-width window (Apple: System Settings not horizontally resizable; GNOME: AdwClamp 600;
Windows: ~1000–1100 px; Material: adapt list width / multi-column). SettingsCard's wrap threshold
only handles *narrow* widths; it is not a cap. Microsoft's cap (~1000–1100 px) is loose enough that the rule
would contradict current Windows guidance. Critics of Ventura object to the *gap on wide windows*,
not to trailing controls on narrow ones.

---

## 5. Legitimate right/trailing-edge conventions the rule must not ban

| Convention | Evidence |
|---|---|
| Right-aligned numeric columns | GOV.UK Design System, https://design-system.service.gov.uk/components/table/ : "When comparing columns of numbers, align the numbers to the right in table cells." Rutter (ALA): "Right-align numbers to help your reader make easier comparisons of magnitude when scanning down columns. To aid scanning in this manner you will need consistent precision"; otherwise "align numbers to the decimal point". Material 1 archive data tables: "Right-aligned numeric columns Left-aligned text columns". |
| Trailing chevron / disclosure / info button in lists | Apple HIG lists-and-tables (trailing disclosure indicator, info button); GNOME boxed lists ("go-next-symbolic arrow placed at the end"). |
| Overflow / More menu, secondary list actions | Apple HIG toolbars ("the More menu" on the trailing edge); M3 lists (snippet) "Place secondary actions, like a bookmark or menu, in the trailing position."; GNOME header bars, https://developer.gnome.org/hig/patterns/containers/header-bars.html : "Menus, which are typically placed at the end." |
| Primary/commit action in toolbars and dialogs | Apple toolbars ("put it on the trailing side of the toolbar"); Apple alerts (default on trailing side); Win32 ("Place UI elements that complete a task in the lower-right corner"; "Right-align commit buttons"); GNOME (affirmative after cancel, i.e. right in LTR); M1 (affirmative on the right). Note Windows puts the primary button LEFT of Cancel within the right-aligned group. |
| Window controls | macOS traffic lights are on the **left**: Apple Support "Mac tips for Windows switchers", https://support.apple.com/en-gb/HT204216 : "Buttons for closing, minimising and maximising a window are in the top-left corner of the window."; "Move and arrange app windows", https://support.apple.com/en-my/guide/mac-help/mchlp2469/27/mac/27 : "the green button in the top-left corner of the window". GNOME default titlebar layout is `'appmenu:close'` (close at the right) per gsettings-desktop-schemas org.gnome.desktop.wm.preferences `button-layout`. Windows: "Title bar" design guidance, https://learn.microsoft.com/en-us/windows/apps/design/basics/titlebar-design (ms.date 2024-07-31): "If you use tabs as the main element of your app, use the title bar space and keep caption controls anchored to the right." (The page lists "Caption controls (minimize, maximize, restore, close)"; it does not state the side elsewhere in so many words.) So the owner's example "macOS traffic lights" is a **left-edge** convention, not a right-edge one. |
| Screen corners/edges for frequent targets | Tog: corners are "magic pixels"; NN/g Fitts: macOS menu bar at top edge, Windows taskbar at bottom. |
| RTL mirroring → say "trailing", not "right" | Apple HIG Right to left, https://developer.apple.com/design/human-interface-guidelines/right-to-left : "System-provided UI frameworks support right-to-left (RTL) by default, allowing system-provided UI components to flip automatically in the RTL context." / "Don't reverse the order of numerals in a specific number." Material 1 archive bidi, https://material.io/archive/guidelines/usability/bidirectionality.html : "UIs for languages that are read from right-to-left (RTL), such as Arabic and Hebrew, should be mirrored". NN/g: F-pattern and attention flip in RTL. |
| Close buttons on dialogs/tabs | Not uniformly on the right. Material 1 full-screen dialogs (https://material.io/archive/guidelines/components/dialogs.html): "Both the discard action (the “X” at the top left of the screen) and the Back button close the full-screen dialog and discard changes", while "The confirmation action in the top right of the screen uses descriptive verbs". Side of tab close buttons and ordinary dialog "X" buttons not verified with a primary source (see unverified). Treat as platform convention: exempt, but follow the platform. |

**Verdict, item 5:** The rule must exempt at least: numeric columns; trailing chevrons/disclosure and
info buttons in list rows; overflow/More menus and secondary row actions; platform-ordered dialog and
toolbar commit buttons; window caption controls (side is platform-specific — macOS left, Windows/GNOME
right); and it should be phrased in terms of the trailing edge (logical, RTL-mirrored), not "right".

---

## 6. "Eye exercises for eye health" — is it pseudoscience?

### 6a. Bates method
- Wikipedia, https://en.wikipedia.org/wiki/Bates_method (secondary): "The Bates method is an ineffective and potentially dangerous alternative therapy aimed at improving eyesight." … "No type of training has been shown to change the refractive power of the eye." Cites optometrist Elwin Marg (1952): "Most of his claims and almost all of his theories have been considered false by practically all visual scientists." (The word "pseudoscience" appears only in the article's sidebar navigation, not as its verdict.)
- AAO "Ask an Ophthalmologist", "Can Eye Exercises Improve My Eyesight?" (June 5, 2015; Michael X Repka, MD), https://www.aao.org/eye-health/ask-ophthalmologist-q/can-eye-exercises-improve-my-eyesight — Q: "e.g. the Bates method? Does it work?" A: "There is no irrefutable (undeniable) evidence that eye exercises can affect uncorrected visual acuity (sharpness of vision). Eye exercises may be of benefit for some eye misalignment conditions."

### 6b. AAO Complementary Therapy Assessment, "Visual Training for Refractive Errors" (August 2013)
URL: https://aao.org/Assets/9ddadf62-c784-4a58-9193-bc404272fe2c/635121685199770000/visual-training-for-refractive-errors-2013-pdf
- Scope: "Eye exercises may include, muscle relaxation techniques, biofeedback, eye patches, eye massages, the use of under-corrected prescription lenses, and/or nutritional supplements."
- "There is Level I evidence that visual training for control of accommodation has no effect on myopia."
- "No evidence was found that visual training 1) has any effect on the progression of myopia; 2) improves visual function for patients with hyperopia or astigmatism; or 3) improves vision lost through disease processes, such as age-related macular degeneration, glaucoma, or diabetic retinopathy."
- Subjective gains: "an improvement in subjective VA for patients with myopia that have undertaken visual training has been shown, but no corresponding physiological cause for the improvement has been demonstrated."
- "The only risk attributable to visual training is financial."

### 6c. Meta-analysis on China's school eye-exercise programme for myopia (According to PubMed)
Lin Z, Xiao F, Cheng W. "Eye exercises for myopia prevention and control: a comprehensive systematic review and meta-analysis of controlled trials." Eye (Lond) 2024;38(3):473-480 (epub 2023-09-22). PMID 37740051. [DOI](https://doi.org/10.1038/s41433-023-02739-x)
- What "eye exercises" means here (full text, https://pmc.ncbi.nlm.nih.gov/articles/PMC10858027/): "compulsory eye exercises for schoolchildren, to be performed twice a day during school days—a policy dating to the 1960s, based on eye acupressure from traditional Chinese medicine". So it is evidence about an acupressure routine, not about eye-movement drills.
- 11 studies, 921 participants; most with some risk of bias. Visual acuity effect "not better than control (SMD = -0.50, 95% CI -1.16 to 0.16 … P = 0.14)"; refractive error "did not differ from control"; a protective RR 0.40 in 7 studies.
- Conclusion: "the results suggest that eye exercises have limited to no efficacy in preventing or controlling myopia progression. Until robust evidence supports their efficacy, available evidence suggests retiring the eye-exercise policy."

### 6d. The exception: convergence insufficiency (CITT) (According to PubMed)
- CITT Study Group. "Randomized clinical trial of treatments for symptomatic convergence insufficiency in children." Arch Ophthalmol 2008;126(10):1336-49. PMID 18852411. [DOI](https://doi.org/10.1001/archopht.126.10.1336)
  - 221 children aged 9–17; four arms: home pencil push-ups (HBPP), home computer vergence/accommodative therapy + pencil push-ups (HBCVAT+), office-based vergence/accommodative therapy with home reinforcement (OBVAT), office-based placebo (OBPT).
  - 12-week CISS symptom scores: OBVAT 15.1 vs 21.3 (HBCVAT+), 24.7 (HBPP), 21.9 (placebo), P < .001.
  - "A successful or improved outcome was found in 73%, 43%, 33%, and 35% of patients in the OBVAT, HBPP, HBCVAT+, and OBPT groups, respectively." → home exercises were no better than placebo; only supervised office therapy beat placebo.
  - "Office-based vergence accommodative therapy is an effective treatment for children with symptomatic convergence insufficiency."
- CITT-ART Investigator Group. "Effect of Vergence/Accommodative Therapy on Reading in Children with Convergence Insufficiency: A Randomized Clinical Trial." Optom Vis Sci 2019;96(11):836-849. PMID 31651592. [DOI](https://doi.org/10.1097/OPX.0000000000001442)
  - 310 children 9–14; 16 weeks; reading comprehension gain 3.7 vs 3.8 points, difference -0.12 (95% CI -1.89 to 1.66), not significant.
  - "office-based vergence/accommodative therapy was no more effective than office-based placebo therapy for improving reading performance on standardized reading tests after 16 weeks of treatment."

### 6e. AAO on screen use and eye discomfort
URL: https://www.aao.org/eye-health/tips-prevention/digital-devices-your-eyes
- "While using devices will not damage your eyes permanently, staring at them for a long time can cause temporary discomfort." … "we blink less when we stare at our devices." … "Look up and away. Remember to give your eyes a break occasionally. Make it a habit to look up from the screen and look at an object in the distance for a bit."
- Relevance: the AAO advice is about blinking and looking into the *distance* (relaxing near focus), not about sweeping the eyes sideways across a screen. Lateral saccades across a monitor keep the same focal distance.

**Verdict, item 6:** Broadly correct, with a precise carve-out. Supported: there is no good evidence
that general eye exercises improve visual acuity, refractive error (myopia, hyperopia, astigmatism) or
disease-related vision loss (AAO 2013; the 2023/24 meta-analysis covers China's acupressure-based
school routine and found limited to no effect on myopia), and the Bates method is regarded as
ineffective and potentially harmful. NOT supported as stated: "eye exercise is pseudoscience" in all
forms — supervised office-based vergence/accommodative therapy is an evidence-based treatment for
symptomatic convergence insufficiency in children (CITT 2008), though home pencil push-ups did no
better than placebo and the therapy did not improve reading (CITT-ART 2019). Nothing found links UI
eye travel to eye health in either direction; the UI argument should rest on time, attention and
proximity, not on health. Suggested wording: "Making the eyes travel has no health benefit: apart from
supervised therapy for specific binocular disorders such as convergence insufficiency, eye exercises
have not been shown to improve vision."

---

## Overall synthesis for the rule

- Strongest FOR: proximity/closeness (NN/g 2010, 2020), Penzo's label–field distance timings,
  NN/g horizontal attention (80/20 on 1920 px; peak moved only ~200 px for +900 px width),
  old Apple center-equalized guidance, Win32 "keep a maximum width" (600 relative px), Ventura critiques,
  Rutter "Don't stretch tables", LukeW/Etre (n=23): form buttons aligned with the (left-aligned)
  fields were processed most efficiently ("people's eyes had less distance to travel"); success
  rates were 100% for five of six designs, so the effect is efficiency, not errors.
- Strongest AGAINST/limits: every major platform ships trailing switches in settings rows; Microsoft
  explicitly endorses right-aligned controls at ~1000–1100 px; Apple's current macOS HIG endorses a
  mini switch "Within a grouped form … in a single row"; NN/g endorses the right side for
  secondary content and calls patterns convention-dependent; Fitts costs are logarithmic and mouse-only;
  Penzo is small and artificial; the evidence is about *gap and width*, not side.
- Reformulation the evidence supports: "Keep a control within easy reach of its label: cap the width
  of label–control rows (platform caps range from 600 px — AdwClamp default, Win32 control-panel guidance —
  to about 1000–1100 px in current Windows app-settings guidance; Refactoring UI's 600px is an example,
  not a cap), or right-align labels
  next to left-aligned controls (center-equalized), or stack the label above. Don't push primary or
  frequently used items to the trailing edge of a wide container. Trailing-edge placement is fine for
  platform conventions (dialog/toolbar commit buttons in platform order, window controls on their
  platform's side, numeric columns, chevrons, overflow menus) and for rarely used secondary items.
  Write 'trailing', not 'right', so it mirrors in RTL."

---

## Unverified / not found
- Das, McEwan & Douglas (2008) full paper: only the abstract was read (PDF behind a Cloudflare challenge, tried with curl and perplexity_fetch). Its sample size, statistics and whether top-aligned labels were tested are unverified. A WebSearch summary claiming "top-aligned labels were no faster than right aligned" came from a slideshare, not the paper — not used.
- WWDC 2006 session remark "They're left aligned labels. They should be right aligned." appeared only in a search summary; not fetched, not used.
- Refactoring UI body text: from search snippets of book copies, not an official page. Only the chapter title is verified on refactoringui.com.
- Material 3 lists/breakpoints text: from search-index snippets; the pages need JavaScript.
- Close buttons on tabs and dialogs: no primary source fetched for the side (e.g. browser tab close button, dialog "X"). Only the Windows title-bar caption controls ("anchored to the right") and macOS/GNOME window controls are verified.
- Leader lines: definition only; no evidence they improve wide label–value rows.
- Pointer travel on wide desktop screens: no controlled study of far-edge controls in desktop settings rows found; the large-display literature is about wall-sized displays.
- No study links on-screen eye travel (saccades across a UI) to eye health, positive or negative.
- Federighi's denial that System Settings came from iOS: only as reported by Tsai (links to MacRumors); not fetched.
- Penzo sample size: not reported in the article.

---

## URLs consulted

### Fetched successfully
- https://www.nngroup.com/articles/horizontal-attention-original-research/
- https://www.nngroup.com/articles/horizontal-attention-leans-left/
- https://www.nngroup.com/articles/f-shaped-pattern-reading-web-content/
- https://www.uxmatters.com/mt/archives/2006/07/label-placement-in-forms.php
- https://www.lukew.com/ff/entry.asp?504
- https://www.lukew.com/ff/entry.asp?571
- https://blog.viditb.com/redesigning-the-macos-ventura-form-layout/
- https://learn.microsoft.com/en-us/windows/apps/design/basics/titlebar-design
- https://en.wikipedia.org/wiki/Leader_(typography)
- https://www.dgp.toronto.edu/~ravin/papers/chi2005_vacuum.pdf
- https://napier-repository.worktribe.com/output/232426/using-eye-tracking-to-evaluate-label-alignment-in-online-forms (Wayback capture)
- https://www.nngroup.com/articles/fitts-law/
- https://www.asktog.com/columns/022DesignedToGiveFitts.html
- https://www.nngroup.com/articles/closeness-of-actions-and-objects-gui/
- https://www.nngroup.com/articles/gestalt-proximity/
- https://www.nngroup.com/articles/toggle-switch-guidelines/ (nothing on placement)
- https://www.nngroup.com/articles/ok-cancel-or-cancel-ok/
- https://www.nngroup.com/articles/data-tables/ (nothing on alignment)
- https://alistapart.com/article/web-typography-tables/
- https://alistapart.com/article/zebrastripingdoesithelp/
- https://acko.net/files/zoomer/apple-hig-2008.pdf
- https://marioaguzman.github.io/design/layoutguidelines
- https://developer.apple.com/design/human-interface-guidelines/layout.md
- https://developer.apple.com/design/human-interface-guidelines/windows.md
- https://developer.apple.com/design/human-interface-guidelines/right-to-left.md
- https://developer.apple.com/design/human-interface-guidelines/alerts.md
- https://developer.apple.com/design/human-interface-guidelines/toggles.md
- https://developer.apple.com/design/human-interface-guidelines/toolbars.md
- https://developer.apple.com/design/human-interface-guidelines/lists-and-tables.md
- https://developer.apple.com/design/human-interface-guidelines/menus.md
- https://developer.apple.com/design/human-interface-guidelines/buttons.md
- https://developer.apple.com/design/human-interface-guidelines/disclosure-controls.md
- https://developer.apple.com/design/human-interface-guidelines/the-menu-bar.md
- https://support.apple.com/en-gb/HT204216
- https://support.apple.com/en-my/guide/mac-help/mchlp2469/27/mac/27
- https://www.macstories.net/stories/macos-ventura-the-macstories-review/8/
- https://mjtsai.com/blog/2023/06/01/centering-the-macos-ventura-form-layout/
- https://developer.gnome.org/hig/patterns/containers/boxed-lists.html
- https://developer.gnome.org/hig/patterns/containers/header-bars.html
- https://developer.gnome.org/hig/patterns/feedback/dialogs.html
- https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/property.Clamp.maximum-size.html
- https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/class.Clamp.html
- https://gnome.pages.gitlab.gnome.org/libadwaita/doc/main/class.PreferencesPage.html
- https://raw.githubusercontent.com/GNOME/libadwaita/main/src/adw-preferences-page.ui
- https://raw.githubusercontent.com/GNOME/libadwaita/main/src/adw-preferences-page.c
- https://raw.githubusercontent.com/GNOME/libadwaita/main/src/adw-clamp.c
- https://raw.githubusercontent.com/GNOME/gsettings-desktop-schemas/master/schemas/org.gnome.desktop.wm.preferences.gschema.xml.in
- https://learn.microsoft.com/en-us/windows/apps/design/app-settings/guidelines-for-app-settings
- https://learn.microsoft.com/en-us/dotnet/communitytoolkit/windows/settingscontrols/settingscard
- https://learn.microsoft.com/en-us/windows/win32/uxguide/vis-layout
- https://learn.microsoft.com/en-us/windows/win32/uxguide/win-dialog-box
- https://learn.microsoft.com/en-us/windows/apps/design/controls/dialogs-and-flyouts/dialogs
- https://material.io/archive/guidelines/components/lists-controls.html
- https://material.io/archive/guidelines/components/data-tables.html
- https://material.io/archive/guidelines/components/dialogs.html
- https://material.io/archive/guidelines/usability/bidirectionality.html
- https://developer.android.com/guide/topics/large-screens/user-interface
- https://design-system.service.gov.uk/components/table/
- https://en.wikipedia.org/wiki/Bates_method
- https://www.aao.org/eye-health/ask-ophthalmologist-q/can-eye-exercises-improve-my-eyesight
- https://aao.org/Assets/9ddadf62-c784-4a58-9193-bc404272fe2c/635121685199770000/visual-training-for-refractive-errors-2013-pdf
- https://www.aao.org/eye-health/tips-prevention/digital-devices-your-eyes
- https://pmc.ncbi.nlm.nih.gov/articles/PMC10858027/
- PubMed: PMID 18852411 (https://doi.org/10.1001/archopht.126.10.1336), PMID 31651592 (https://doi.org/10.1097/OPX.0000000000001442), PMID 37740051 (https://doi.org/10.1038/s41433-023-02739-x)

### Search-snippet only (text seen in search results, page not fetched or not renderable)
- https://refactoringui.com/ (official TOC; chapter body text from snippets of book copies)
- https://m3.material.io/components/lists/guidelines
- https://m3.material.io/foundations/layout/breakpoints

### Failed / not usable
- https://courses.cs.ttu.ee/w/images/7/7c/ITI0209_22_08_Tips_for_Layout.pdf (proxy tunnel closed)
- https://developer.apple.com/library/archive/documentation/UserExperience/Conceptual/OSXHIGuidelines/WindowLayout.html (redirects to current HIG)
- https://web.archive.org/web/2015/https://developer.apple.com/library/mac/documentation/UserExperience/Conceptual/OSXHIGuidelines/WindowLayout.html (no capture / blocked)
- https://m3.material.io/components/lists/guidelines (direct fetch: JavaScript-only)
- https://m2.material.io/components/lists , /data-tables , /dialogs , bidirectionality (JavaScript shell)
- https://napier-repository.worktribe.com/OutputFile/232504 and /232503 (Cloudflare challenge; curl and perplexity_fetch both failed)
- https://aao.org/complimentary-therapy-assessment/visual-training-refractive-errors-cta--october-200 (no body text; used the PDF instead)
- https://www.nngroup.com/articles/wide-screen-design/ (404)
- https://mjtsai.com/blog/2025/09/08/mac-layout-guidelines/ (curl failed; not retried)
