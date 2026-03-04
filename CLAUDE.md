# Front Royal Go — Hugo Website

## Project Overview

Static Hugo site for a Go (baduk/weiqi) club in Front Royal, VA. No external theme — custom layouts and CSS only.

## Structure

- `hugo.toml` — site config
- `layouts/_default/baseof.html` — base template (head, theme toggle, theme JS)
- `layouts/index.html` — home page template (logo, meeting info, about, resources)
- `static/css/style.css` — all styles (CSS variables, light/dark/auto theming, responsive)
- `static/logolight.svg` — dark-on-transparent logo for light backgrounds
- `static/logodark.svg` — white-on-transparent logo for dark backgrounds
- `content/_index.md` — landing page front matter
- `deploy.sh` — build + deploy to S3 + CloudFront invalidation

## Theming

Light/dark/auto mode toggle via `data-theme` attribute on `<html>`. CSS variables handle colors. JS in baseof.html handles toggle state, localStorage persistence, and logo swapping. A blocking inline script in `<head>` prevents flash of wrong theme on load.

## Deployment

Run `./deploy.sh`. Requires AWS CLI configured with appropriate credentials. Targets S3 bucket `frorogo.org` and CloudFront distribution `E1YUJTSVZOMTLD`.

## Design Principles

- No JavaScript frameworks — minimal inline JS for theme toggle only
- No external dependencies (fonts, CSS frameworks, themes)
- Mobile-first responsive design
- Go-board-inspired color palette (warm wood tones light, dark slate dark)
