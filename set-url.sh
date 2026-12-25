#!/usr/bin/env bash
# Optional. Adds the absolute URLs that canonical, Open Graph image and sitemap need.
# Usage: bash set-url.sh https://your-username.github.io/2026-seo-portfolio
set -euo pipefail
cd "$(dirname "$0")"
url="${1:-}"; url="${url%/}"
if [[ ! "$url" =~ ^https://[A-Za-z0-9./_-]+$ ]]; then
  echo "Usage: bash set-url.sh https://your-username.github.io/2026-seo-portfolio" >&2; exit 1
fi
U="$url" perl -0pi -e 's{<!-- site-url:start -->.*?<!-- site-url:end -->}{<!-- site-url:start -->\n<link rel="canonical" href="$ENV{U}/">\n<meta property="og:url" content="$ENV{U}/">\n<meta property="og:image" content="$ENV{U}/assets/og.png">\n<!-- site-url:end -->}s' index.html
printf '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n  <url><loc>%s/</loc></url>\n</urlset>\n' "$url" > sitemap.xml
echo "Set to $url/"
