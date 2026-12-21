<div align="center">

# Dev OptionXi

**A single-page portfolio and services site with transparent pricing, built with Next.js 16.**

Websites, online stores, mobile apps, ERP and CRM, with prices visitors can see and play with before they ever get in touch.

[![Next.js](https://img.shields.io/badge/Next.js-16-000000?logo=nextdotjs&logoColor=white)](https://nextjs.org)
[![React](https://img.shields.io/badge/React-19-61DAFB?logo=react&logoColor=black)](https://react.dev)
[![TypeScript](https://img.shields.io/badge/TypeScript-5-3178C6?logo=typescript&logoColor=white)](https://www.typescriptlang.org)
[![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-4-06B6D4?logo=tailwindcss&logoColor=white)](https://tailwindcss.com)
[![Docker](https://img.shields.io/badge/Docker-ready-2496ED?logo=docker&logoColor=white)](#run-with-docker)

<br />

<img src="docs/screenshots/hero-light.png" alt="Dev OptionXi landing page in light mode" width="900" />

</div>

---

## Overview

This is the portfolio of **Jibin Victor John**, an independent full-stack developer. The goal of the site is simple: let a potential client see the work, understand the price, and start a conversation in a couple of taps, without a contact form that disappears into the void.

Everything lives on one page, and every enquiry ends in a pre-filled WhatsApp message or email.

## Features

- **Interactive hero** with a swipeable stack of service cards (web apps, websites, stores, mobile apps, ERP, CRM, SEO) and a rate card that jumps straight to the matching pricing tab.
- **Live work gallery** with client websites and Google Play apps, each linking to the real project.
- **Pricing you can play with**
  - Website builder: tick the add-ons you want and the total updates instantly.
  - Online store calculator: drag a monthly-sales slider to compare the yearly cost of a GPay store, a payment-gateway store, WordPress and Shopify.
  - Plans for mobile apps, ERP and CRM, including honest "keep in mind" notes on each.
- **Enquiry flow that carries your choices.** Whatever you picked in pricing is written into the message, which opens in WhatsApp or your email client, ready to send.
- **Light and dark mode** with the preference remembered between visits.
- **Mobile first.** Responsive layout, a floating WhatsApp button on small screens, and large touch targets.
- **Tiny footprint.** One page, just Next.js, React and lucide-react as dependencies, and a standalone Docker image.

## Screenshots

<table>
  <tr>
    <td width="50%"><img src="docs/screenshots/work-websites.png" alt="Work section showing client websites" /></td>
    <td width="50%"><img src="docs/screenshots/work-apps.png" alt="Work section showing published mobile apps" /></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Client websites</b>, each linking to the live project</sub></td>
    <td align="center"><sub><b>Mobile apps</b> published on Google Play</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/screenshots/pricing-websites.png" alt="Website pricing builder with selectable add-ons" /></td>
    <td width="50%"><img src="docs/screenshots/pricing-store-dark.png" alt="Online store cost calculator in dark mode" /></td>
  </tr>
  <tr>
    <td align="center"><sub><b>Website builder</b> with a running total</sub></td>
    <td align="center"><sub><b>Store cost calculator</b>, shown in dark mode</sub></td>
  </tr>
</table>

### Dark mode

<img src="docs/screenshots/hero-dark.png" alt="Dev OptionXi landing page in dark mode" width="900" />

### On mobile

<img src="docs/screenshots/mobile.png" alt="Hero, work and pricing sections on a phone" width="700" />

## Tech stack

| Area | Tools |
| --- | --- |
| Framework | [Next.js 16](https://nextjs.org) (App Router, `standalone` output) |
| UI | React 19, TypeScript 5 |
| Styling | Tailwind CSS 4 with CSS variables for theming |
| Icons | [lucide-react](https://lucide.dev) |
| Fonts | Instrument Sans and Bricolage Grotesque via `next/font` |
| Delivery | Docker (multi-stage, Node 24 Alpine), GitHub Actions, GHCR |

## Getting started

You need **Node.js 20 or newer** (the Docker image uses Node 24).

```bash
# 1. Clone
git clone https://github.com/optionxi/optionxi-portfolio.git
cd optionxi-portfolio

# 2. Install
npm install

# 3. Run the dev server
npm run dev
```

Open [http://localhost:3000](http://localhost:3000).

### Scripts

| Command | What it does |
| --- | --- |
| `npm run dev` | Start the development server |
| `npm run build` | Create a production build |
| `npm run start` | Serve the production build |
| `npm run lint` | Lint with ESLint |

### Configuration

The site works with no configuration. One optional environment variable changes where enquiries are sent:

| Variable | Purpose |
| --- | --- |
| `NEXT_PUBLIC_WHATSAPP_NUMBER` | WhatsApp number for every enquiry button, in international format (for example `919876543210`). Non-digits are stripped. |

```bash
# .env.local
NEXT_PUBLIC_WHATSAPP_NUMBER=919876543210
```

> `NEXT_PUBLIC_` variables are baked in at **build time**. If you build the Docker image yourself, pass the value into the build stage (an `ARG` plus `ENV` in the `builder` stage of the `Dockerfile`) rather than at `docker run`.

## Customising the content

All the copy and data live at the top of [`src/app/page.tsx`](src/app/page.tsx), so most edits need no component changes.

| To change | Edit |
| --- | --- |
| Mobile apps in the Work section | `APPS` |
| Client websites in the Work section | `SITES` and `CLIENTS` |
| Tools and technologies shown | `STACK` |
| Website pricing and add-ons | `NEXT` and `WP` |
| App, store, ERP and CRM plans | `APP_PLANS`, `STORE`, `ERP`, `CRM` |
| Hero rate card | `RATES` |
| Process steps | `STEPS` |
| Social links | `SOCIALS` |
| Contact email | `EMAIL` |

Images go in `public/assets/`:

```text
public/assets/
├── flutter-app/   # app screenshots, e.g. stockex.png
├── website/       # client site screenshots, e.g. paalana.png
├── web-app/       # web dashboard screenshots
└── jibin.jpeg     # profile photo
```

Each entry in `APPS` and `SITES` maps its image name to `/assets/<folder>/<name>.png`, so adding a project is a one-line change plus one image.

## Run with Docker

The `Dockerfile` is a three-stage build (dependencies, build, minimal runner) that serves the Next.js standalone output as a non-root user.

```bash
docker compose up -d --build
```

The site is then available at [http://localhost:3004](http://localhost:3004) (host port `3004` maps to container port `3000`).

Or without Compose:

```bash
docker build -t optionxi-portfolio .
docker run -d -p 3004:3000 --name optionxi-portfolio optionxi-portfolio
```

## Deployment

Pushing to `master` triggers [`.github/workflows/deploy.yml`](.github/workflows/deploy.yml), which:

1. Builds the image on an ARM64 runner and pushes it to GitHub Container Registry, tagged `latest` and with the commit SHA.
2. Connects to the server over SSH, pulls the new image, replaces the running container and prunes old images.

To use it on your own server, add these repository secrets:

| Secret | Value |
| --- | --- |
| `SERVER_HOST` | Server hostname or IP |
| `SERVER_USER` | SSH user |
| `SSH_PRIVATE_KEY` | Private key for that user |

The runner is ARM64 to match an ARM server. If yours is x86, change `runs-on: ubuntu-24.04-arm` to `ubuntu-latest`.

## Project structure

```text
.
├── src/app/
│   ├── page.tsx          # The whole site: data, sections and components
│   ├── layout.tsx        # Root layout, fonts, metadata
│   ├── globals.css       # Tailwind import and theme variables
│   └── site.webmanifest  # Web app manifest and icons
├── public/assets/        # Project screenshots and profile photo
├── docs/screenshots/     # Images used in this README
├── .github/workflows/    # Build and deploy pipeline
├── Dockerfile            # Multi-stage production image
└── docker-compose.yml    # One-command local or server run
```

## Contact

Interested in working together? Use the enquiry form on the site, or email **support@optionxi.com**.

---

<div align="center">
<sub>Built by <a href="https://github.com/optionxi">OptionXi</a> · Jibin Victor John</sub>
</div>