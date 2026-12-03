#!/usr/bin/env bash
# Create a new site folder from sites/_template.
# Usage: bash sites/new-site.sh example.co.uk
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Usage: bash sites/new-site.sh <domain>" >&2
  exit 1
fi

domain="$1"
domain="${domain#http://}"; domain="${domain#https://}"; domain="${domain#www.}"; domain="${domain%%/*}"
here="$(cd "$(dirname "$0")" && pwd)"
target="$here/$domain"

if [ -e "$target" ]; then
  echo "sites/$domain already exists, nothing changed." >&2
  exit 1
fi

cp -R "$here/_template" "$target"
today="$(date +%Y-%m-%d)"
for f in "$target/SITE.md" "$target/CHANGELOG.md"; do
  sed -i.tmp -e "s/{{DOMAIN}}/$domain/g" -e "s/{{DATE}}/$today/g" "$f" && rm "$f.tmp"
done

echo "Created sites/$domain. Next: fill in sites/$domain/SITE.md"
