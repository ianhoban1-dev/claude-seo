# My Sites

This folder holds one SEO project per website. Everything about a site lives in
its own folder, named after the domain, so audits, keyword research, reports and
content for different sites never get mixed up.

```
sites/
  README.md            # this file
  CLAUDE.md            # tells Claude where to save work for each site
  new-site.sh          # creates a new site folder from the template
  _template/           # the blank starting point for every new site
  irssuk.co.uk/        # one folder per website
    SITE.md            # site profile: business, goals, competitors, access
    CHANGELOG.md       # dated log of SEO changes made to the live site
    audits/            # full audits, e.g. 2026-12-03-full-audit.md
    keywords/          # target keywords, research exports, rank snapshots
    reports/           # monthly / progress reports
    content/           # content briefs, drafts, page rewrites
    data/              # raw exports (Search Console, GA4, crawls)
```

## Add a new website

From the repository root:

```bash
bash sites/new-site.sh example.co.uk
```

Then open `sites/example.co.uk/SITE.md` and fill in the profile. You can also just
ask Claude: "add a new site for example.co.uk".

## Run SEO work for a site

Start Claude Code in this folder and name the site, for example:

- `/seo audit https://irssuk.co.uk`, then "save it to the irssuk.co.uk site folder"
- "Do keyword research for irssuk.co.uk"
- "Write this month's SEO report for irssuk.co.uk"

`sites/CLAUDE.md` tells Claude to file each result in the right site folder with a
dated file name, so you build up a history you can compare over time.

## File naming

Use dates at the start of file names so they sort in order:
`YYYY-MM-DD-<what-it-is>.md`, for example `2026-12-03-full-audit.md`.

## Privacy

This repository is currently **public** (it is a fork of the open-source
Claude SEO plugin). Anything committed under `sites/` can be seen by anyone.
Keep logins, API keys and private client data out of it, or move site data to a
private repository.
