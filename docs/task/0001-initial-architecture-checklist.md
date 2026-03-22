# Task 0001: Initial Architecture Checklist

## PRD Alignment
1. [x] Confirm V1 scope is read-only and public.
   1. [x] No user accounts, sessions, favorites, reviews, or reservations.
   2. [x] No write flows for public users.
2. [x] Confirm core content types required by the PRD.
   1. [x] Restaurant profiles.
   2. [x] Multiple physical locations per restaurant.
   3. [x] Tags for cuisine, price range, and dietary attributes.
   4. [x] Discovery by zones and malls.
   5. [x] Global search by name, keyword, and tag.
3. [x] Confirm out-of-scope items are excluded from V1.
   1. [x] Reviews and ratings.
   2. [x] Detailed menus.
   3. [x] Reservations and delivery links.
   4. [x] User favorites and accounts.

## Implementation Checklist

### 1. Project foundation
1. [x] Set up Astro project structure.
   1. [x] Confirm routes live in `src/pages/`.
   2. [x] Confirm reusable UI lives in `src/components/`.
   3. [x] Confirm shared layouts live in `src/layouts/`.
2. [x] Configure Tailwind CSS v4 and daisyUI.
   1. [x] Verify global stylesheet entry point.
   2. [x] Confirm daisyUI component classes are available.
   3. [x] Establish base design tokens and spacing scale.
3. [x] Establish content/data conventions.
   1. [x] Define naming rules for restaurants, zones, malls, and tags.
   2. [x] Decide where relational data will live and how it will be queried.

### 2. Data model and content structure
1. [x] Design the relational schema in Supabase/PostgreSQL.
   1. [x] Create `restaurants` table.
   2. [x] Create `locations` table with restaurant linkage.
   3. [x] Create `tags` table.
   4. [x] Create join table(s) for many-to-many relationships.
2. [x] Model PRD discovery dimensions.
   1. [x] Support zone-based grouping.
   2. [x] Support mall-based grouping.
   3. [x] Support tag-based filtering.
   4. [x] Support searchable restaurant names and descriptions.
3. [x] Define content fields for restaurant profiles.
   1. [x] Name.
   2. [x] Description.
   3. [x] Tags.
   4. [x] Locations.

### 3. Page and route architecture
1. [x] Create core public routes.
   1. [x] Home page.
   2. [x] Restaurant detail page.
   3. [x] Zone listing pages.
   4. [x] Mall listing pages.
   5. [x] Tag listing pages.
2. [x] Define route parameters and slugs.
   1. [x] Restaurant slug strategy.
   2. [x] Zone slug strategy.
   3. [x] Mall slug strategy.
   4. [x] Tag slug strategy.
3. [x] Add shared layouts and navigation.
   1. [x] Global header.
   2. [x] Global footer.
   3. [x] Browse/search entry points.

### 4. Search and discovery
1. [x] Implement global search UI.
   1. [x] Search input component.
   2. [x] Search results state.
   3. [x] Empty and no-result states.
2. [x] Implement search behavior.
   1. [x] Match by restaurant name.
   2. [x] Match by keywords in descriptions.
   3. [x] Match by tags.
3. [x] Implement browse filters.
   1. [x] Zone filter.
   2. [x] Mall filter.
   3. [x] Tag filter.

### 5. SEO and content quality
1. [x] Add page-level metadata.
   1. [x] Title tags.
   2. [x] Meta descriptions.
   3. [x] Canonical URLs.
2. [x] Add structured data where relevant.
   1. [x] Restaurant schema.
   2. [x] Breadcrumb schema.
3. [x] Ensure indexable discovery pages.
   1. [x] Generate crawlable links for all major collections.
   2. [x] Avoid JS-only routing for core content.

### 6. Performance and delivery
1. [ ] Prefer static generation for V1 pages.
   1. [ ] Pre-render content-heavy routes when possible.
   2. [ ] Keep JavaScript minimal.
2. [ ] Optimize media and page weight.
   1. [ ] Use appropriately sized images.
   2. [ ] Avoid unnecessary client-side libraries.
3. [ ] Validate fast first load and accessibility.
   1. [ ] Check semantic HTML.
   2. [ ] Check keyboard navigation.

### 7. Supabase integration
1. [ ] Set up secure data access.
   1. [ ] Configure environment variables.
   2. [ ] Separate public read access from privileged access.
2. [ ] Implement data fetching helpers.
   1. [ ] Fetch restaurant lists.
   2. [ ] Fetch restaurant detail data.
   3. [ ] Fetch grouped discovery data.
3. [ ] Validate relational queries.
   1. [ ] Restaurant to locations.
   2. [ ] Restaurant to tags.
   3. [ ] Zone and mall associations.

### 8. Validation and release readiness
1. [ ] Verify PRD coverage.
   1. [ ] Restaurant profiles render correctly.
   2. [ ] Zone, mall, and tag browsing work.
   3. [ ] Search returns relevant results.
2. [ ] Verify non-goals stay out of scope.
   1. [ ] No auth UI.
   2. [ ] No review submission.
   3. [ ] No reservation flow.
3. [ ] Run production checks.
   1. [ ] Type checks.
   2. [ ] Build succeeds.
   3. [ ] Spot-check generated pages.
