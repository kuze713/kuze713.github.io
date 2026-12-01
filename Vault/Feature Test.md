---
title: Feature Test
description: A private page to check that every Markdown feature renders correctly.
publish: false
---

This note is hidden from the site because of `publish: false` in its frontmatter. To preview it on the website, change it to `publish: true`, check the page, then change it back (or delete the note).

## Wikilinks

Link notes with double brackets: [[Basic Commands]], with an alias: [[Basic Commands|Linux commands]], or to a folder: [[Cyber Security]]. To link to a heading, write the note name, a `#`, then the heading text inside double brackets.

## Highlight and underline

This is ==highlighted text== and this is <u>underlined text</u>. A colored highlight looks like ==important=={yellow}.

## Comments

%%This is an author comment. It is styled as a small editorial note on the website.%%

## Callouts

> [!note] A note
> Callouts work like in Obsidian, with **formatting** inside.

> [!warning]
> Warnings get a warm tint.

> [!tip] Tip
> Use `> [!type]` for a callout. Types: note, abstract, info, todo, tip, success, question, warning, failure, danger, bug, example, quote.

> [!success]
> Green means success.

> [!danger]- Foldable and collapsed
> Click the title to open. Use `[!type]-` for collapsed and `[!type]+` for open-by-default.

> [!question]+ Foldable and open
> Click the title to close.

## Code

```python
# Variables
name = "Alice"
age = 25
print(f"Name: {name}, Age: {age}")
```

## Tables

| Tool | Purpose |
|---|---|
| `nc` | Read and write data over network connections |
| `grep` | Search text for patterns |
| `ssh` | Connect to a remote machine |

## Equations

Inline math like $E = mc^2$ and display math:

$$
\int_0^1 x^2\,dx = \frac{1}{3}
$$

## Task list

- [x] Set up the site
- [ ] Write the first note
- [-] Cancelled item

## Highlight colours

==Default highlight==, <mark style="background: #FF5582A6;">red</mark>, <mark style="background: #BBFABBA6;">green</mark>, <mark style="background: #ADCCFFA6;">blue</mark>.

## Images

Drop an image into the Vault and embed it with `![[image.png]]`, resize with `![[image.png|300]]`, or float it with `![[image.png|right|200]]`.

## Pasted images

Set Obsidian, Files and links, Default location for new attachments to `_attachment` (inside the Vault). Pasted images are published from there.
