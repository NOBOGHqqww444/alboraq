---
name: "Buraq (بُراق) Luxury Travel Design System"
description: "A clean, airy, RTL-first luxury Arabic travel and tourism design system pairing Deep Midnight Blue with Warm Amber Gold and Sky Turquoise."
---

## Overview

Buraq (بُراق) is a modern luxury Arabic (RTL) travel and tourism platform designed for discerning travelers and operational staff across the Arab world. The interface balances editorial calm with high-trust transactional clarity—combining generous whitespace, crisp elevated cards, and refined Arabic geometric typography.

The visual direction follows a **Clean Luxury Minimalist** aesthetic: light-first surfaces (`#F8FAFC`) that let destination photography breathe, anchored by Deep Midnight Blue (`#0F2942`) for authoritative headers and typography, Warm Amber Gold (`#D97706`) for primary booking actions and VIP moments, and Sky Turquoise (`#0EA5E9`) for secondary wayfinding and availability highlights.

## Colors

The palette preserves Buraq's exact brand colors while providing contrast-compliant tonal companions for containers, borders, and status indicators.

- **Midnight Blue (`primary`):** `#0F2942` — Used for headers, primary navigation, brand marks, and high-emphasis typography.
- **Amber Gold (`accent`):** `#D97706` — Used for primary CTAs ("احجز الآن"), VIP seat badges, and key highlights. Paired with deep midnight/espresso text (`#0F2942`) for crisp legibility on gold fills.
- **Sky Turquoise (`secondary`):** `#0EA5E9` — Used for secondary accents, active filter indicators, and route highlights.
- **Background & Surfaces:** Soft Off-White (`#F8FAFC`) canvas with Pure White (`#FFFFFF`) elevated cards.
- **Status Semantics:** Emerald Green (`#059669`) for confirmed bookings (`مؤكد`), Warm Amber (`#D97706`) for pending review (`قيد المراجعة`), Soft Red (`#DC2626`) for rejected requests (`مرفوض`), and a neutral grey (`surface-container` / `on-surface-variant`) for cancelled bookings (`ملغي`).

```yaml
colors:
  primary: "#0F2942"
  on-primary: "#FFFFFF"
  primary-container: "#E9F1FF"
  on-primary-container: "#0F2942"
  accent: "#D97706"
  on-accent: "#0F2942"
  accent-container: "#FEF3C7"
  on-accent-container: "#78350F"
  secondary: "#0EA5E9"
  on-secondary: "#0F2942"
  secondary-container: "#E0F2FE"
  on-secondary-container: "#0369A1"
  surface: "#F8FAFC"
  surface-container-lowest: "#FFFFFF"
  surface-container-low: "#F1F5F9"
  surface-container: "#E2E8F0"
  on-surface: "#0F2942"
  on-surface-variant: "#475569"
  outline: "#64748B"
  outline-variant: "#CBD5E1"
  success: "#059669"
  on-success: "#1C1C1C"
  success-container: "#D1FAE5"
  on-success-container: "#065F46"
  warning: "#B45309"
  on-warning: "#FFFFFF"
  warning-container: "#FEF3C7"
  on-warning-container: "#78350F"
  error: "#DC2626"
  on-error: "#FFFFFF"
  error-container: "#FEE2E2"
  on-error-container: "#991B1B"
```

## Typography

Buraq uses a dual-font Arabic geometric sans-serif hierarchy hosted on Google Fonts: **Cairo** for bold, architectural headlines and numerical prices, **Tajawal** for airy, highly legible Arabic body copy and metadata, and **IBM Plex Mono** for boarding-pass codes, passport numbers, and reference IDs.

All layouts operate in right-to-left (`dir="rtl"`) with `tabular-nums` applied to prices, dates, seat counts, and KPI metrics.

```yaml
typography:
  display-lg:
    fontFamily: "Cairo"
    fontSize: 36px
    fontWeight: 700
    lineHeight: 44px
    letterSpacing: 0px
  display-lg-mobile:
    fontFamily: "Cairo"
    fontSize: 28px
    fontWeight: 700
    lineHeight: 36px
    letterSpacing: 0px
  headline-lg:
    fontFamily: "Cairo"
    fontSize: 24px
    fontWeight: 700
    lineHeight: 32px
    letterSpacing: 0px
  headline-md:
    fontFamily: "Cairo"
    fontSize: 20px
    fontWeight: 700
    lineHeight: 28px
    letterSpacing: 0px
  title-lg:
    fontFamily: "Cairo"
    fontSize: 18px
    fontWeight: 700
    lineHeight: 26px
    letterSpacing: 0px
  title-md:
    fontFamily: "Cairo"
    fontSize: 16px
    fontWeight: 600
    lineHeight: 24px
    letterSpacing: 0px
  body-lg:
    fontFamily: "Tajawal"
    fontSize: 16px
    fontWeight: 500
    lineHeight: 24px
    letterSpacing: 0px
  body-md:
    fontFamily: "Tajawal"
    fontSize: 14px
    fontWeight: 400
    lineHeight: 22px
    letterSpacing: 0px
  body-sm:
    fontFamily: "Tajawal"
    fontSize: 12px
    fontWeight: 400
    lineHeight: 18px
    letterSpacing: 0px
  label-lg:
    fontFamily: "Cairo"
    fontSize: 14px
    fontWeight: 700
    lineHeight: 20px
    letterSpacing: 0px
  label-md:
    fontFamily: "Cairo"
    fontSize: 12px
    fontWeight: 600
    lineHeight: 16px
    letterSpacing: 0px
  label-sm:
    fontFamily: "Cairo"
    fontSize: 11px
    fontWeight: 600
    lineHeight: 14px
    letterSpacing: 0px
  mono-md:
    fontFamily: "IBM Plex Mono"
    fontSize: 13px
    fontWeight: 500
    lineHeight: 18px
    letterSpacing: 0.5px
```

## Layout & Spacing

Buraq uses a mobile-first **Fluid Grid** (`390px` viewport) with generous `20px` horizontal page margins and `16px` card gaps. Every spacing value follows a `4px` base grid (`4px`, `8px`, `12px`, `16px`, `20px`, `24px`, `32px`) so stacked cards, timeline items, and bottom navigation bars align cleanly.

```yaml
spacing:
  gutter-xs: 4px
  gutter-sm: 8px
  gutter-md: 12px
  gutter-lg: 16px
  gutter-xl: 24px
  page-margin: 20px
  section: 28px
```

## Elevation & Depth

Hierarchy is achieved through clean tonal contrast between the Soft Off-White background (`#F8FAFC`) and Pure White elevated cards (`#FFFFFF`), paired with subtle, diffused ambient shadows (`0 8px 24px -4px rgba(15, 41, 66, 0.06)`). Glassmorphic overlays (`bg-white/25 backdrop-blur-md` with crisp white border) are reserved exclusively for floating favorite buttons and availability badges over hero destination photography.

## Shapes

Buraq uses a consistent, welcoming corner-radius system: **16px (`lg`)** for all elevated cards, boarding-pass tickets, and modal sheets; **12px (`md`)** for primary and secondary buttons, inputs, and tab containers; **8px (`sm`)** for compact badges; and **9999px (`full`)** for filter chips, status pills, and circular icon buttons.

```yaml
rounded:
  sm: 8px
  DEFAULT: 12px
  md: 12px
  lg: 16px
  xl: 20px
  full: 9999px
```

## Motion & Micro-interaction

Interactions are crisp, smooth, and unhurried—reflecting a luxury concierge experience. State transitions (button presses, chip selection, favorite toggles) respond within `150ms` using `ease-out`, while tab panels and drawers settle over `250ms`.

```yaml
motion:
  state-change:
    duration: 150ms
    delay: 0ms
    timingFunction: ease-out
  surface-enter:
    duration: 250ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
```

## Voice & Content Strategy

- **Tone of Voice:** Warm, hospitable, and refined Modern Standard Arabic—welcoming travelers with clarity and confidence without unnecessary hype.
- **Terminology:** Use consistent Arabic travel terms across all screens: `رحلة` (trip), `احجز الآن` (Book Now), `حجوزاتي` (My Bookings), `قيد المراجعة` (Pending Review), `مؤكد` (Confirmed), `مرفوض` (Rejected), `ملغي` (Cancelled), `تأكيد` (Approve), `رفض` (Reject), `إرسال طلب الحجز` (Submit booking request), `مقاعد VIP` (VIP seats), `نقل بالباص` (Bus transfer), `موعد` (Departure).
- **Numbers & Currency:** Use Western Arabic numerals (`0-9`) with `tabular-nums` for prices (`ر.س`), dates, star ratings, and seat counts so tabular data and boarding passes scan effortlessly.

## Components

Component implementations live as individual HTML sticker sheet files in
`components/`. Each file contains the canonical, styled HTML components with
`<!-- COMPONENT: name -->` comment markers. Read each file before use.

- **Badge** → `@components/badge.html` — `badge-numeric`, `badge-dot`
- **Button** → `@components/button.html` — `button-primary`, `button-icon`, `button-with-icon`
- **Card** → `@components/card.html` — `card-elevated`, `card-action`, `card-interactive`, `card-interactive-2`
- **Chip** → `@components/chip.html` — `chip-action`, `chip-input`, `chip-with-icon`
- **Tabs** → `@components/tabs.html` — `tabs-horizontal`, `tabs-with-icon`

## Product Rules (aligned with the team guide)

These rules override any earlier mock content. Screens must follow them.

- **Land trips only.** Every trip is by bus. No flight tickets, airport codes, flight icons, or train transfers. Routes show city names (e.g. الرياض ← العلا) with a `directions_bus` icon.
- **No online payment.** The app sends a *booking request*. There is no payment method, no card or wallet UI, and no taxes line. The total is **"الإجمالي المستحق"** and is computed by the server: room price per person + VIP seat supplement (Standard = 0).
- **Trip and departure are separate.** A trip has no dates or seat count. Dates, bus, and VIP supplement belong to a *departure* (`موعد`). Seats come from the bus.
- **Review window.** A pending request holds its seats for up to 24 hours. A ticket and QR appear only after confirmation.
- **Booking statuses:** `قيد المراجعة` → `مؤكد` | `مرفوض` | `ملغي`. Cancelled uses the neutral style.
- **One role per account.** There is no role switcher and no demo login. Guests may browse trips but cannot book. The role comes from the signed-in account, and the router sends each role to its own shell.
- **Role-based bottom navigation.**
  - Customer: الرئيسية / استكشف / حجوزاتي / حسابي
  - Staff: الطلبات / الإشغال / حسابي
  - Admin: managed from the admin dashboard (no admin tab for customers)
- **Admin user management** can only switch an account between customer and staff, and activate or deactivate it. The admin role cannot be assigned from the app.
- **Removed from mock content:** ratings, promotional notifications, saved travel documents, preferred currency, concierge, membership counters. Saved travel documents may return later.

