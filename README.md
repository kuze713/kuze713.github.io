# Digital Garden: Obsidian + Jekyll + GitHub Pages

A personal website and digital garden where an **Obsidian vault is the content source**. Write notes in Obsidian, push to GitHub, and the site updates automatically.

**Live site:** https://kuze713.github.io

## Features

- **Obsidian-friendly Markdown:** wikilinks, embeds, callouts, highlights, comments, task lists, math and code blocks.
- **Automatic navigation:** every folder and note in the Vault appears in the sidebar tree. No config edits when you add files.
- **Client-side search** across note titles, folder names and note contents.
- **Table of contents** on every page with headings (hover the right edge, click to pin).
- **Light and dark mode** with a toggle button that remembers your choice.
- **Responsive layout:** fixed sidebar on desktop, slide-in menu on mobile.
- **GitHub Actions deployment** to GitHub Pages, with the correct `baseurl` set automatically.

## Project structure

```
.
├── Vault/                    # Obsidian vault: everything here is published
│   ├── _attachment/          # pasted images (published, hidden from the sidebar)
│   └── ...                   # your notes and folders
├── portfolio-details/        # home.md, about.md, profile image, extra pages
├── site/                     # the theme
│   ├── _layouts/             # page layouts
│   ├── _includes/            # sidebar
│   ├── _plugins/             # custom plugins (vault.rb reads the Vault and converts Obsidian syntax)
│   └── assets/               # CSS, JavaScript, fallback logo
├── .github/workflows/pages.yml
├── _config.yml               # site title, description, logo, url, baseurl
├── Gemfile / Gemfile.lock
├── LICENSE
└── README.md
```

Rules for what gets published:

- **Published:** `.md` notes and common media files (images, PDF, audio, video) inside `Vault/` and `portfolio-details/`.
- **Skipped:** any file or folder whose name starts with `.` or `_` (such as `.obsidian` or `_templates`), except attachment folders named `_attachment` or `_attachments`.
- **Hidden notes:** a note with `publish: false` in its frontmatter is not built into the site.

## Quick start

Requirements: Ruby 3.x and Bundler.

```bash
git clone <your-repo-url>
cd <your-repo>
bundle install        # installs gems into ./vendor/bundle (no sudo needed)
bundle exec jekyll serve --livereload
```

Open http://127.0.0.1:4000. The site rebuilds when you save files in `Vault/` or `portfolio-details/`.

Changes to `_config.yml` or `site/_plugins/` need a restart of the command. For a completely clean rebuild:

```bash
rm -rf _site .jekyll-cache
bundle exec jekyll serve --livereload
```

## Writing notes

Open the `Vault/` folder in Obsidian. Frontmatter is optional:

```yaml
---
title: My Note            # defaults to the file name
description: Shown under the title
aliases: [Another Name]   # extra names for [[wikilinks]]
order: 1                  # sidebar sorting (lower first)
publish: false            # keep this note off the site
---
```

Supported syntax:

| Feature | Syntax |
|---|---|
| Wikilinks | `[[Note]]`, `[[Note\|alias]]`, `[[Note#Heading]]` |
| Image embeds | `![[img.png]]`, `![[img.png\|300]]`, `![[img.png\|right\|200]]` |
| Callouts | `> [!note] Title` (all Obsidian types and aliases) |
| Foldable callouts | `> [!warning]-` collapsed, `> [!warning]+` open |
| Highlights | `==text==`, a coloured highlight like `==text=={yellow}`, or `<mark style="background:#FF5582A6">text</mark>` |
| Underline | `<u>text</u>` |
| Comments | `%%comment%%` is shown as a small editorial note |
| Task lists | `- [ ]`, `- [x]`, `- [-]` |
| Math | `$inline$` and `$$block$$` (KaTeX) |
| Code | fenced blocks with syntax colours |
| Tables | standard Markdown tables (keep a blank line before the table) |

Every folder also gets an automatic index page that lists its contents.

### Attachments and pasted images

In Obsidian go to **Settings, Files and links, Default location for new attachments**, choose **In the folder specified below**, and enter `_attachment`. Images in `Vault/_attachment/` are published and found by file name, so `![[Pasted image 2025.png]]` just works.

### Home and About pages

`portfolio-details/home.md` is the home page and `portfolio-details/about.md` is the About page. Any other `.md` file in that folder is added to the top menu (set `nav: false` to leave it out). Put your profile image there too, and set its file name as `logo:` in `_config.yml`.

## Configuration

Edit `_config.yml`:

| Key | Meaning |
|---|---|
| `title` | Name shown in the sidebar and browser tab |
| `description` | Short text under the name |
| `logo` | Image file inside `portfolio-details/` used as the sidebar logo |
| `url` | `https://USERNAME.github.io` or your custom domain |
| `baseurl` | `""` for a user site or custom domain, `"/repo-name"` for a project site |
| `vault_dir`, `details_dir` | Folder names of the vault and the portfolio pages |

## Deploying to GitHub Pages

1. Create a GitHub repository and push this project.
2. Go to **Settings, Pages** and set **Source** to **GitHub Actions**.
3. Push to `main`. The workflow in `.github/workflows/pages.yml` builds the site and deploys it.

The workflow passes the correct `baseurl` to Jekyll, so keep `baseurl: ""` in `_config.yml` for local work.

For a custom domain, add it under **Settings, Pages** and put it in `url:` in `_config.yml`. Search and all links work with both a root URL and a custom domain.

## Privacy checklist

Everything inside `Vault/` and `portfolio-details/` is public once you push, and **the Markdown source is also public in the repository**.

- Keep private notes outside `Vault/`.
- `publish: false` hides a note from the website, but the file is still readable in the repository.
- The text of `%%comments%%` is also visible in the repository source.
- `.gitignore` is an allow-list: only the site files, `Vault/` and `portfolio-details/` are tracked, and `Vault/.obsidian/` is never tracked. Run `git status` before your first push.

## Troubleshooting

| Problem | Fix |
|---|---|
| `bundle install` fails with a permissions error | `bundle config set --local path vendor/bundle`, then run it again |
| Plugin or config change has no effect | Stop the server (Ctrl+C) and start it again |
| Old styles after a rebuild | Hard refresh with Ctrl+Shift+R |
| A table shows as plain `\|` text | Add a blank line before the table |
| A wikilink looks dimmed and dashed | No published note or folder has that name |
| Images missing on the deployed site | Make sure the image folder is committed (check `.gitignore`) |

## License

This project is licensed under the [MIT License](LICENSE).
