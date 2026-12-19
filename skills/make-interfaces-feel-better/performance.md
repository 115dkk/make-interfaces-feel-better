# Performance

Transition specificity, GPU compositing hints, and how fast a tool people use all day has to answer.

## Transition Only What Changes

Never use `transition: all` or Tailwind's `transition-all`. Always specify the exact properties that change. Tailwind's bare `transition` maps to a curated default list of colors, opacity, shadow, and transforms, not to `all`; still prefer naming exactly what changes.

### Why

- `transition: all` forces the browser to watch every property for changes
- Causes unexpected transitions on properties you didn't intend to animate (colors, padding, shadows)
- Prevents browser optimizations

### CSS Example

```css
/* Good — only transition what changes */
.button {
  transition-property: scale, background-color;
  transition-duration: 150ms;
  transition-timing-function: ease-out;
}

/* Bad — transition everything */
.button {
  transition: all 150ms ease-out;
}
```

### Tailwind

```tsx
// Good — explicit properties
<button className="transition-[scale,background-color] duration-150 ease-out">

// Bad — transition all
<button className="transition-all duration-150 ease-out">
```

### Tailwind `transition-transform` Note

`transition-transform` in Tailwind maps to `transition-property: transform, translate, scale, rotate` — it covers all transform-related properties, not just `transform`. Use this when you're only animating transforms. For multiple non-transform properties, use the bracket syntax: `transition-[scale,opacity,filter]`.

## Use `will-change` Sparingly

`will-change` hints the browser to pre-promote an element to its own GPU compositing layer. Without it, the browser promotes the element only when the animation starts — that one-time layer promotion can cause a micro-stutter on the first frame.

This particularly helps when an element is changing `scale`, `rotation`, or moving around with `transform`. For other properties, it doesn't help much — the browser can't composite them on the GPU anyway.

### Rules

```css
/* Good — specific property that benefits from GPU compositing */
.animated-card {
  will-change: transform;
}

/* Good — multiple compositor-friendly properties */
.animated-card {
  will-change: transform, opacity;
}

/* Bad — never use will-change: all */
.animated-card {
  will-change: all;
}

/* Bad — properties that can't be GPU-composited anyway */
.animated-card {
  will-change: background-color, padding;
}
```

### Useful Properties

| Property | GPU-compositable | Worth using `will-change` |
| --- | --- | --- |
| `transform` | Yes | Yes |
| `opacity` | Yes | Yes |
| `filter` (blur, brightness) | Yes | Yes |
| `clip-path` | Newer Chromium only | Rarely; not reliable cross-browser |
| `top`, `left`, `width`, `height` | No | No |
| `background`, `border`, `color` | No | No |

### When to Skip

Modern browsers are already good at optimizing on their own. Only add `will-change` when you notice first-frame stutter — Safari in particular benefits from it. Don't add it preemptively to every animated element; each extra compositing layer costs memory.

## Daily-Use Tools Answer at Once

For a tool people use most working days, repeating the same small actions many
times (a mail client, an issue tracker, an editor, a mixer), speed is the
feature. A utility opened now and then needs none of this, and no command
palette.

- **The first visible response starts within 100ms.** Gmail's creator, Paul Buchheit, put the threshold
  "where interactions feel instantaneous" at 100ms; Superhuman treats it as
  the maximum and aims below 50ms
  ([Superhuman](https://blog.superhuman.com/superhuman-is-built-for-speed/)).
  0.1 second is also where NN/g places the limit for feeling that one is
  manipulating the interface directly
  ([Response Times](https://www.nngroup.com/articles/response-times-3-important-limits/)).
- **Show the user's own change without waiting for the network.** Apply it
  locally and sync behind it. Linear: "creating an issue, changing its status,
  or navigating a workspace doesn't require a network round trip"
  ([Linear](https://linear.app/now/rebuilding-delta-sync-read-path)). Show an
  honest sync state, and if the server refuses, put the change back and say
  why. This does not apply to payments or to any action that cannot be undone
  (see [write.md](write.md#when-the-app-acts-say-so)).
- **Keep motion off the path of frequent actions** (see Motion Restraint in
  [animations.md](animations.md#motion-restraint)).
- **Every frequent action has a keyboard shortcut,** shown on the control it
  triggers (see [write.md](write.md#keys-and-shortcuts)), and a command palette
  reaches every command by name, so a person can find what they cannot see.
  Open it with `Ctrl+K` (`Cmd+K` on macOS) where that key is free: rich-text
  editors use it to insert a link, and code editors to start a chord.
