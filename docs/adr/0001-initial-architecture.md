# ADR 0001: Initial Architecture and Technology Stack

## Status
Proposed

## Context
We are building a comprehensive directory website to help users discover restaurants across Guatemala. As outlined in `docs/PRD.md` (V1), the platform is strictly informative, focusing on restaurant profiles, locations (zones/malls), tags, and search functionality.

Key technical context and constraints for V1:
- The site is read-only for public users (no user accounts, sessions, or dynamic user state).
- SEO and fast page load times are critical for a directory site.
- Data is highly relational (e.g., a single restaurant entity maps to multiple physical locations, tags, and zones).
- We need a rapid UI development approach to build out the directory components.

## Decision
We have decided on the following technology stack for the initial architecture:

1. **Core Framework: Astro**
   - *Why:* Astro is specifically designed for content-heavy, informative websites. It ships zero JavaScript by default, resulting in excellent performance and SEO, which is ideal for a public directory.
2. **UI Library: daisyUI (with Tailwind CSS)**
   - *Why:* daisyUI provides pre-designed, semantic component classes built on top of Tailwind CSS. It allows for rapid prototyping and clean HTML markup without writing heavy custom CSS for standard components like cards, navbars, and search inputs.
3. **Database: Supabase (PostgreSQL)**
   - *Why:* We require a robust relational database to handle the one-to-many relationships (e.g., one Restaurant has many Locations) and many-to-many relationships (e.g., Restaurants and Tags). Supabase provides a powerful PostgreSQL database with an easy-to-use API for fetching data to inject into our Astro pages.

## Consequences

**Positive:**
- **Performance & SEO:** Astro's static site generation (SSG) or server-side rendering (SSR) will ensure the directory pages load instantly and are easily indexed by search engines.
- **Development Speed:** daisyUI will significantly reduce UI development time.
- **Data Integrity:** PostgreSQL (via Supabase) perfectly models our relational data structure (Restaurants -> Locations) and provides a scalable foundation if we add features like user accounts and reviews in V2.
- **Simplicity:** By omitting user sessions and authentication in V1, we drastically reduce the security and state management overhead.

**Negative / Risks:**
- **Supabase Overkill:** Using a full Supabase Postgres instance for a strictly informative, read-only site could be considered slightly overpowered, but it heavily mitigates technical debt for the planned V2 features (user accounts, favorites, reviews).
