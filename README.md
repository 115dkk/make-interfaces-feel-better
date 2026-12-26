# Make Interfaces Feel Better

An [Agent Skill](https://docs.anthropic.com/en/docs/claude-code/skills) based on the article [Details that make interfaces feel better](https://jakub.kr/writing/details-that-make-interfaces-feel-better).

This skill teaches AI coding assistants (Claude Code, Codex, etc.) the small design engineering details that compound into a great interface.

This fork extends the original (which is web/CSS-focused) with the items below. The original has since moved to [jakubkrehel/skills](https://github.com/jakubkrehel/skills), where it was split into separate `better-*` skills; this fork keeps one skill and takes content from there where it fits (the writing rules and the type size floors so far).

- **Qt guidance** (`qt.md`) — how each principle maps onto Qt Widgets and QML, why QSS must stay a color-only layer, and how to build chrome with QPainter and design tokens instead
- **Color discipline** (`color.md`) — palette restraint, color tokenization, and dark mode background rules
- **Interruptions and consent** (`interruptions.md`) — full-screen takeovers, security ceremonies, escape routes, countdown wording, warning habituation, showing a machine-readable code without teaching people to trust one, and consent prompts with nothing pre-ticked and no pressure
- **Layout** (`layout.md`): controls kept near their labels instead of at the far end of a wide row, width caps for settings pages and forms, what the trailing edge is for (rarely used items and platform conventions), labels above fields, sticky headers and banners kept off the focused control, and Qt's form layout and dialog button box
- **Forms** (`forms.md`): ask for nothing twice in one process, name each field's purpose with `autocomplete`, and keep the submit button enabled and say what is missing when it is pressed
- **Icon discipline** (`icons.md`) — stroke weight matched to text, states through `currentColor`, outline versus fill, sizing, RTL flipping
- **Product copy** (`write.md`): name things by what the user gets, keep internals off the screen, cut filler, give the product no persona (it does not chat, comfort, sell itself or write prose), say what the thing is in the headline, let a policy page prove by its contents, turn raw errors into instructions, shelve explanations behind an info button or expander instead of printing them under every setting, fill key names in from the binding and teach a shortcut where it is used, disclose what the app does on the user's behalf, offer undo instead of asking first, check an entry once it is finished, ship every string in every locale, use a middle dot only to join two items and never to list, keep Korean UI in 합니다체, close dialogs with 닫기 and write counts in Arabic numerals, and write READMEs for users and developers rather than as advertisements
- **Game writing** (`game-write.md`): build the protagonist's situation before the feature, let the machine speak like a machine and the characters like people, keep keys, guide arrows and the account out of characters' mouths, give characters work to do instead of features to recite, teach one control at a time, name chapters without giving the story away, keep real outages out of the fiction, and put clues in the world instead of numbered hint ladders
- **Size floors** (`typography.md`): small text is an exception you justify, with web and Qt floors taken from real complaints rather than mockups
- **Field lessons** from shipping a multi-skin Qt desktop app — QSS selector traps (specificity ties, `Q_OBJECT` class matching), size-hint propagation and scroll-area clipping, item views with custom-painted rows, theme switching that goes stale, offscreen pixel verification (golden galleries, perceptibility measurement), status-glyph legibility, and variable-font weights under QSS

## What it covers

- Text wrapping (`text-wrap: balance` / `pretty`)
- Concentric border radius for nested elements
- Contextual icon animations with opacity, scale, and blur
- Font smoothing on macOS
- Tabular numbers for dynamic values
- Interruptible animations (CSS transitions vs keyframes)
- Enter animations with split and stagger
- Subtle exit animations
- Optical vs geometric alignment
- Shadows instead of borders
- Image outlines for depth
- Palette restraint and color tokens (fork addition)
- Qt Widgets/QML adaptation of all principles (fork addition)
- Readable text size floors (fork addition)
- Controls near their labels and row width caps (fork addition)
- Loading indicators matched to the length of the wait (fork addition)
- Forms that ask once and keep the submit button enabled (fork addition)
- Response time and keyboard paths for daily-use tools (fork addition)
- Product copy and error messages (fork addition)

## Installation

As a Claude Code plugin, which also installs the copy check hook described below:

```
/plugin marketplace add 115dkk/make-interfaces-feel-better
/plugin install make-interfaces-feel-better@115dkk-screen
```

As a plain skill for Claude Code, Codex and other agents (no hook):

```bash
npx skills add 115dkk/make-interfaces-feel-better
```

## Copy check hook

The plugin registers a `PreToolUse` hook on `Write`, `Edit` and `MultiEdit`. Before the edit lands, the hook takes the lines it adds that contain Hangul, together with the other lines it adds within three lines of them, and asks a separate model, Claude Sonnet 5.6 at medium effort through your own `claude` CLI, whether any interface copy, README prose or page published for users (a privacy policy, terms of use, a help site) among them clearly breaks a rule in [`write.md`](skills/make-interfaces-feel-better/write.md).

- A breach denies the edit. The reason quotes each offending expression, one finding for each place a rule is broken, names the rule and gives a corrected wording, and Claude rewrites the text before writing it.
- The nearby lines let the judge see code next to the copy, such as `{error.message}` rendered on the line below a Korean label.
- Anything else goes through unchanged. Edits that add no line with Hangul, agent instruction files (`CLAUDE.md`, `AGENTS.md`, `SKILL.md` and Markdown under `skills/` or `.claude/`), tests, `.github`, files under `~/.claude` and `~/.codex`, and files listed in the repository's `.hookignore` are passed without calling the model. For other Markdown files the judge decides whether the text is a page users read or an internal document it leaves alone.
- If the judge cannot run (no `claude` on `PATH`, a timeout, an error), the edit goes through and Claude is told it was not checked.

Each judged edit costs one model call, about 5 to 10 seconds, on your Claude plan. The hook needs `claude` on `PATH` and nothing else: it is a program for Windows, macOS and Linux that comes with the plugin, built in [good-korean-claude](https://github.com/115dkk/good-korean-claude), where its source is. Copy in other languages is not judged yet.

To keep the hook off files it should not judge, such as quoted source text or copy you have already settled, list them in a `.hookignore` file at the root of the repository. It uses `.gitignore` syntax:

```gitignore
# Legal text supplied by counsel, kept word for word
public/legal/
# Strings copied from the platform's own guidelines
src/i18n/platform-*.json
```

The hook reads only the `.hookignore` at the root of the git repository that contains the edited file, not one in a subdirectory. As in git, a file inside an excluded directory cannot be brought back with `!`. The translationese hook of [good-korean-claude](https://github.com/115dkk/good-korean-claude) follows the same file.

### Games

In a game the hook also judges the text inside the fiction (dialogue, monologue, quest, item and skill text) and adds [`game-write.md`](skills/make-interfaces-feel-better/game-write.md) to the rules. It does this only in a repository that says it is a game, by having a `.hookgame` file at its root.

- An empty `.hookgame`, or one that holds only comments, makes every file in the repository part of the game.
- A `.hookgame` with patterns, in the same `.gitignore` syntax as `.hookignore`, makes only the matching files part of the game. The rest of the repository is judged against `write.md` alone.

```gitignore
# Only these directories hold the game's text
src/game/
public/locales/
```

A repository without `.hookgame` is never judged against `game-write.md`. A game file still costs one model call for each edit: both rule files go to the judge together, and a denial is headed 게임 문구 판정(write.md, game-write.md). Files listed in `.hookignore` are still passed without a call, and `.hookgame` is read only at the root of the git repository that contains the edited file.

Claude Code keeps running the hooks of the plugin version it loaded at startup until the process exits, and `/clear` does not change that, so a session that was already open when the plugin updated still calls the old hook. When the hook finds that it is not the version recorded in `installed_plugins.json`, it runs the installed version's program with that version's `write.md` instead, so new rules and `.hookignore` handling reach sessions that are already open. This only happens in sessions that loaded a version with this behaviour. A change to `hooks/hooks.json` itself, such as a new hook or new arguments, still needs a restart of Claude Code.

## Usage

Once installed, Claude will automatically apply these principles when building UI components, reviewing frontend code, or implementing animations.

You can also invoke it manually:

```
/make-interfaces-feel-better
```

## License

MIT — see [LICENSE](LICENSE).
