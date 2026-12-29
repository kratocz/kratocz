# AGENTS.md

This file provides guidance to AI agents (Claude Code, Cursor, Aider, etc.) when working with code in this repository.

## Project Overview

This is a personal website for Petr Kratochvíl built with MkDocs Material. The site runs at https://krato.cz/ and is automatically deployed to GitHub Pages from the `main` branch within 1 minute via CI/CD.

## Architecture

- **Framework**: MkDocs with Material theme
- **Content**: Markdown files in `/docs/` directory
- **Multilingual**: Czech (`cs/`), English (`en/`) and Polish (`pl/`) versions
- **Deployment**: Automated GitHub Actions workflow for GitHub Pages
- **Package Management**: Poetry for Python dependencies

## Development Commands

### Local Development
```bash
./dev                    # Start development server (mkdocs serve)
poetry run mkdocs serve  # Alternative way to serve locally
```

### Build and Deploy
```bash
poetry install                    # Install dependencies
poetry run mkdocs build           # Build static site (output in ./site/)
poetry run mkdocs build --strict  # Pre-commit check: fails on warnings such as broken links
```

If the build fails with `Unrecognised theme name: 'material'`, the active Poetry environment has no dependencies installed (Poetry silently creates a fresh one when the default Python changes); run `poetry install`.

The GitHub Actions workflow automatically handles deployment when pushing to `main`. It does not run on pull requests, so a PR shows no checks and `mkdocs build --strict` is the only gate before merge. Its INFO message listing the `cv-old-*.md` files as not included in nav is expected.

## Project Structure

```
/
├── docs/                 # Content source
│   ├── index.md         # Main homepage
│   ├── cs/cv.md         # Czech CV
│   ├── en/cv.md         # English CV
│   ├── pl/cv.md         # Polish CV
│   └── assets/          # Static assets referenced in docs (common.css, QR codes incl. qr-<lang>-cv.svg for the print header)
├── overrides/           # Custom MkDocs theme overrides (main.html adds the print-header QR code to the CV pages and the analytics snippet to all pages)
├── mkdocs.yml           # MkDocs configuration
├── pyproject.toml       # Poetry configuration
├── README.md            # GitHub profile page (repeats the homepage's profiles and projects)
├── scripts/print-cv.sh  # Print check: CV page count in all three languages
├── scripts/wait-deploy.sh  # Deploy check: waits for the Actions run of HEAD, greps the live page
└── dev                  # Development server script
```

## Content Guidelines

- Main content is multilingual (Czech, English, Polish)
- CV/resume content is in separate language-specific files
- The homepage (`docs/index.md`) serves as the main landing page
- All content uses standard Markdown with some HTML for styling buttons
- Links to external profiles and projects are maintained in the main index
- `README.md` is the author's GitHub profile page and repeats the homepage's profiles and public projects. A new public project goes to `docs/index.md`, `README.md` (same line as the homepage) and all three CVs, and into the order listed under Key sections
- The author's LinkedIn profile (English primary, Czech secondary) repeats the CV's headline, About text and work experience. When a CV change touches those, offer the same change on LinkedIn and make it only when asked; after adding or editing a position there, re-read the headline in both languages, because LinkedIn may overwrite it

### CV Structure and Versions

Each language has a CV file:
- **cv.md** - one file (~100 lines) that prints on three A4 pages; when content is added, check the page count (see Print layout) and cut elsewhere instead of growing to a fourth page

**Language-specific files:**
- `docs/cs/cv.md` (Czech)
- `docs/en/cv.md` (English)
- `docs/pl/cv.md` (Polish)

**Archived files (read-only, do not modify):**
- `docs/cs/cv-old-2025-11-30.md`
- `docs/en/cv-old-2025-11-30.md`
- `docs/pl/cv-old-2025-11-30.md`

**Key sections in cv.md**, in this order (most relevant for a job application first):

- Header - one bullet list with no heading: name and roles, Hledám (Looking for: target positions, forms of cooperation, location with on-site or remote work, availability), Kontakt, Jazyky (Languages), Profily (IT profiles only: GitHub, LinkedIn, YouTube, Docker Hub, Hugging Face), personal data, Aktuální verze CV (links to the three language versions). The first line says who the author is (full-stack developer with the years of experience, DevOps engineer and Linux sysadmin, focus on AI agents) and does not repeat the list of target positions, which belongs to Hledám. The Polish version states in Jazyky that the author does not speak Polish and communicates in English at work
- Pracovní zkušenosti (Work Experience) - reverse chronological; the two latest employers carry nested bullets with the technologies used; "AI specialista" stays at the end of the OSVČ entry. Technologies of the NTIT projects are listed for the employer as a whole, never per project
- Dovednosti (Skills / Umiejętności) - one bullet per domain in this order: Backend, LLM/AI, DevOps & Cloud, Linux, Web, Databáze, Cybersecurity, then "V rozvoji" (In development) as the last bullet. The domain bullets contain only proven skills; aspirational items belong to "V rozvoji"
- Veřejné projekty (Public Projects) - ordered by relevance: AI (kratocz/skills, Claude Code plugin marketplace, MCP Auth Per-Tool RBAC, Open LLM Picks, bibcut), DevOps and Linux (Kratokurz, Ansible playbooks), games (IronHell, Godot Visibility Polygon), Tech Comparisons. The marketplace holds only hook-based plugins, skills such as time tracking or MikroTik audit live in kratocz/skills. Only the author's own repositories are listed; the one fork is MCP Auth Per-Tool RBAC
- Vybrané zkušenosti (Selected Experience / Wybrane doświadczenie) - development with AI agents (Claude Code, 3–8 agents in parallel), PHP expertise, Agile workflow, programming contests
- Vzdělání (Education) - includes the unfinished doctoral study as a single entry dated by the defended rigorous thesis (2013)
- Výzkum (Research)
- Kurzy (Courses / Kursy) - one section with sub-headings AI Development, Cloud Architecture, Cybersecurity & Networking and "Probíhající a plánované" (Ongoing and planned); within a category the newest course comes first
- Zájmy (Interests) - one line, recreational only
- Vizitka QR kód (Business Card QR code)

Lists that are not chronological put the most important item first, both the bullets and the items inside a bullet.

**Important conventions:**

These record the author's decisions. An agent that wants to add a convention from its own editorial choice (for example a cut made to save space) asks first instead of writing it here.

- Keep all three language versions structurally identical
- "AI specialista" / "AI specialist" / "specjalista AI" appears at end of OSVČ/Self-employed description
- LLM/AI skills include: "AI agents, RAG, fine-tuning, Prompt Engineering, AI Interaction Design"
- Course entries format: `**[Course Name](link)** (provider, year, hours; instructor: Name, Company) – topics, final project`; a final project with a public repository links to it; the CCNA 1–4 entry is a deliberate exception (academy courses from 2006, no link and no instructor)
- Use full YouTube URLs in project links (not shortened versions)
- Employer and university names in Work Experience/Education link to their websites (default theme link styling on web; common.css prints all content links as plain text)
- Maintain DRY, SOLID, Scrum in "Selected Experience" section
- Write only experience the author has confirmed and can expand on in an interview; when the origin of a claim is unclear, ask instead of keeping or embellishing it
- Course sections are a condensed copy of the README in [kratocz/learning](https://github.com/kratocz/learning), which is the source of truth: completed courses keep its topics and final project word for word, give the instructor with name and company only (without job title), and the course name carries the link; an ongoing course is one line with the dates of the run actually taken, the instructors, a few topics and the homework handed in so far (videos and downloads linked), without payment details or phone-call notes; planned and long-term considered courses and full syllabi appear only via the link to the learning repo. The Game Design course also names each instructor's better-known former studio (CD Projekt RED, Warhorse Studios). Never name the company that pays for the courses, nor its people - write only "the company that pays for my courses"

### Print layout (CV printed to PDF)

The CV is printed from the browser, so page breaks are controlled by the `@media print` block in `docs/assets/common.css`. Firefox and Safari ignore `break-after: avoid`, so blocks are kept together by an `::after` pseudo-element that reserves space below an element with `break-inside: avoid` and gives it back with a negative margin: `h2`/`h3` reserve 5rem so a heading never ends a page, and the second-to-last list item reserves 2.5rem so the last item never starts a page alone. New keep-together rules should use the same technique.

The same block also makes print compact (12mm page margins, content across the full page width, 0.606rem type, tighter headings and lists) to keep the CV within three A4 pages.

The printed CV has its own header: the photo on the left, the name with the page title under it in the middle, and on the right a QR code of the same size (15mm) with the address of the printed page (`https://krato.cz/<lang>/cv`). `overrides/main.html` puts the QR image before the header on the CV pages only, and the print rules address the header and the content through sibling selectors from it, so other pages keep the plain header; on screen the QR is hidden. The page's `h1` is hidden in print because the header carries the title. The header must not be wider than the page: when it overflowed, the browser shrank the whole page by about 1.8 %, which is why the type size looks odd. The three QR files are static; regenerate one with `qrencode -t SVG -l M -m 2 -o docs/assets/qr-<lang>-cv.svg "https://krato.cz/<lang>/cv"`.

`scripts/print-cv.sh [output-dir]` runs the whole check below for all three languages and prints the page count and the first and last line of each page. To check page breaks, build the site into a temporary directory and append `@page { size: A4; }` to that copy's `assets/common.css` only (headless Chrome prints Letter by default, which moves every break). Serve it with `python3 -m http.server`, print each CV with `chrome --headless=new --no-pdf-header-footer --print-to-pdf=<out.pdf> http://127.0.0.1:<port>/<lang>/cv/` and read the first and last lines of each page with `pdftotext -f N -l N <out.pdf> -`. Check all three languages, since their text lengths differ. The second page is full in Polish and English, the Czech text is shorter; when it overflows, Research moves to the third page and the QR code, in Polish also Interests, lands on a fourth. Free as many lines on the first two pages as the new text takes; the cheapest ones are entries whose last printed line holds nothing but the link.

## Analytics

The site is measured by Cloudflare Web Analytics (no cookies, so no consent banner). The snippet is in the `analytics` block of `overrides/main.html` and therefore on every page including the 404; the redirect stubs do not have it. The token is public and only works for `krato.cz`: Cloudflare rejects hits from other hostnames, so `mkdocs serve` and `scripts/print-cv.sh` do not skew the numbers. The script has no `integrity` attribute on purpose, because Cloudflare does not version it.

Read the data in the Cloudflare dashboard → Observability → Analytics → Web analytics → `krato.cz`. Views up to the last 7 days are exact; older data is kept as a sample of about 10 %, so on a site with little traffic the 30-day view can say "No data" even when there were visits.

## Deployment

- Automatic deployment via GitHub Actions on push to `main`
- Uses Poetry for dependency management
- Python 3.13 is the target version
- Built site is deployed to GitHub Pages
- Site URL: https://krato.cz/ (custom domain)
- After a push, `scripts/wait-deploy.sh [text] [page-path...]` waits for the Actions run of HEAD and checks that every given live page (default `/cs/cv/`) contains the text, e.g. `scripts/wait-deploy.sh 'Open LLM Picks' / /cs/cv/ /en/cv/ /pl/cv/`