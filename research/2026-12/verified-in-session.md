# Sources checked directly in this session

Quotes for claims in the change that the three collected notes do not hold.
Each was read from the page or file named, not from a search snippet.

## Microsoft Korean Localization Style Guide (write.md, Korean Register)

PDF: https://download.microsoft.com/download/5/b/6/5b62389f-4e3b-4c77-bc18-94efba2fa7bb/kor-kor-StyleGuide.pdf
(downloaded and converted with pdftotext)

세요 instead of 십시오

For Microsoft voice, use—세요 instead of—십시오 as an ending form to properly
address the tone and register. This style conveys more natural and conversational user
experiences. Please note that you should use—십시오 when localizing EULA or legal
contents to express a formal tone.

Error message is generally translated into "~니다" style, in which case, a period should
be placed at the end of the Korean text even if English sentence ends with different
punctuation such as a colon. However, if English text is not a full sentence but a phrase,
or ends with a colon + placeholder, you can translate them accordingly as follows.

## QFormLayout (layout.md, Qt)

Qt 6.12 reference, qformlayout.html, read through the Qt documentation tool:

> Style based on the macOS Aqua guidelines. Labels are right-aligned, the
> fields don't grow beyond their size hint, and the form is horizontally
> centered.

> Traditional style used for Windows, GNOME, and earlier versions of KDE.
> Labels are left aligned, and expanding fields grow to fill the available
> space.

> If you want to display each label above its associated field (instead of
> next to it), set this property to WrapAllRows.

QDialogButtonBox (qdialogbuttonbox.html): "The QDialogButtonBox class is a
widget that presents buttons in a layout that is appropriate to the current
widget style."

## Material Components for Android, Dark theme (color.md)

https://github.com/material-components/material-components-android/blob/master/docs/theming/Dark.md

Benefits of a dark theme include: improved battery power conservation for
devices with OLED screens; reduced eye strain; and better visibility in
low-light environments.

The baseline Material `Dark` theme background and surface colors are dark grey
instead of black, which increases visibility for shadows and also reduces eye
strain for light text.

Material motion tokens (SKILL.md principle 6 left unchanged):
https://github.com/material-components/material-components-android/blob/master/docs/theming/Motion.md

**?attr/motionEasingEmphasizedAccelerateInterpolator** | `cubic-bezier: 0.3, 0, 0.8, 0.15` | Easing used for common, M3-styled animations that exit the screen.

## WebKit on text-wrap: pretty (typography.md)

https://webkit.org/blog/16547/better-typography-with-text-wrap-pretty/ (Jen Simmons, 8 April 2025)

> According to an article by the Chrome team, Chromium only makes adjustments
> to the last four lines of a paragraph.

> You might notice that since Safari Technology Preview applies pretty to every
> line of text, not just the last four lines, it has a more significant impact
> on the text.

> In WebKit-based browsers or apps, your text element would need to be many
> hundreds or thousands of lines long to see a performance hit.

## Nielsen Norman Group, Horizontal Attention Leans Left (layout.md)

https://www.nngroup.com/articles/horizontal-attention-leans-left/ (2017), both pages read:

> if we were to slice a maximized page down the middle, 80% of the fixations
> fell on the left half of the screen (even more than our previous finding of
> 69%).

> a 900-pixel increase in screen width has only shifted users' peak attention
> about 200 pixels to the right.

> Keep secondary content to the right. It won't be seen as much here, but
> that's okay
