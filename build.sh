#!/bin/sh
# Wraps the artifact page (baby-leave-planner.html, which has no <html>/<head> skeleton)
# into a standalone index.html that opens directly in any browser or on GitHub Pages.
set -e
cd "$(dirname "$0")"
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '</head>\n<body>\n'
  cat baby-leave-planner.html
  printf '\n</body>\n</html>\n'
} > index.html
echo "Built index.html"
