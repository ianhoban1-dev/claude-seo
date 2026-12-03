# Working on a website's SEO

Each website has its own folder in `sites/<domain>/` (for example `sites/irssuk.co.uk/`).

When the user asks for SEO work on a site:

1. Read `sites/<domain>/SITE.md` first for the business, goals, target areas and competitors.
2. If the folder does not exist, create it with `bash sites/new-site.sh <domain>` and
   ask the user to fill in the gaps in `SITE.md`.
3. Save results into the matching subfolder, with a dated file name
   (`YYYY-MM-DD-<topic>.md`):
   - audits (full, technical, page, local, schema, GEO) -> `audits/`
   - keyword research, rank snapshots -> `keywords/`
   - monthly or progress reports -> `reports/`
   - content briefs, drafts, rewrites -> `content/`
   - raw CSV / JSON exports -> `data/`
4. When a change is made to the live website, add a dated line to `CHANGELOG.md`.
5. Compare against the most recent earlier audit or report in the folder when one exists.
6. Never commit passwords, API keys or other secrets.
