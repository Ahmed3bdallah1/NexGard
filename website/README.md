# Developer documentation site

Static documentation for the Flutter application architecture and Cursor AI rules.

## Contents

| Path | Description |
|------|-------------|
| `index.html` | Architecture overview, lib structure, features, patterns |
| `cursor-rules.html` | Cursor rules setup, download, and installation guide |
| `rules/project-instructions.mdc` | Generic AI rules file (downloadable) |
| `css/styles.css` | Site styles |
| `js/main.js` | Navigation helpers |

## View locally

Open `index.html` in a browser, or serve the folder:

```bash
# Python
cd website && python -m http.server 8080

# Node (npx)
cd website && npx serve .
```

Then visit `http://localhost:8080`.

## Install Cursor rules in a project

1. Download `rules/project-instructions.mdc` (or from the Cursor Rules page).
2. Place it at `.cursor/rules/project-instructions.mdc` in your Flutter repo root.
3. Ensure the frontmatter includes `alwaysApply: true`.
4. Commit the `.cursor/rules/` folder so the team shares the same conventions.

## Customization

- Edit `rules/project-instructions.mdc` for team-specific conventions.
- Update `index.html` feature cards when adding new modules.
- This site intentionally avoids product/app branding — keep it generic for reuse across projects.
