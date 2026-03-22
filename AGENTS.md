# AGENTS.md

This file provides context and guidelines for autonomous coding agents (like Copilot, Cursor, or CLI-based agents) operating within this repository. It contains essential information regarding build systems, test commands, code style, architecture, and established conventions to ensure all agent-generated code seamlessly integrates into the project.

## 1. Core Architecture & Tech Stack

This project is built using:
- **Framework**: Astro (v6+) for building fast, content-focused websites.
- **Styling**: Tailwind CSS (v4) integrated via Vite. And using daisyUI
- **Language**: TypeScript (Strict mode enabled) & JavaScript (ES Modules).
- **Package Manager**: pnpm.
- **Node Engine**: Node.js >= 22.12.0.

### Directory Structure
- `src/pages/`: Astro file-based routing. Each `.astro` file here becomes a route.
- `src/components/`: Reusable UI components (Astro, React, etc., though currently mainly Astro).
- `src/layouts/`: Reusable page layouts wrapping `<slot />`.
- `src/assets/`: Static assets optimized by Astro.
- `src/styles/`: Global stylesheets (where Tailwind entry points might live).
- `public/`: Raw static assets copied directly to the build output.

## 2. Development Workflow & Commands

Use the `pnpm` package manager for all dependency management and script execution.

### Installation
```bash
pnpm install
```

### Build & Dev Commands
- **Start Development Server**: `pnpm run dev` (Runs on http://localhost:4321)
- **Production Build**: `pnpm run build`
- **Preview Production Build**: `pnpm run preview`
- **Astro CLI**: `pnpm run astro [command]`

### Linting & Formatting
Currently, there is no explicit linter script in `package.json`. However, when modifying files, adhere to standard Prettier/ESLint rules for TypeScript and Astro:
- Run type checking: `pnpm run tsc --noEmit` (if TypeScript is strictly configured).
- Format code using the Astro Prettier plugin (if available in the environment).

### Testing
There are currently no predefined test scripts (e.g., Vitest or Jest) in `package.json`. If you are asked to write or run tests, verify if a testing framework like `vitest` needs to be installed first.

**To run a single test (if Vitest is installed later):**
```bash
pnpm exec vitest run src/path/to/component.test.ts
```

## 3. Code Style Guidelines

### 3.1. TypeScript & Typing
- **Strict Typing**: Always use TypeScript. Avoid `any` types. Prefer `unknown` if the type is truly dynamic, or explicitly define an interface/type.
- **Functions**: Prefer destructoring and defaults in function body
- **Types**: Prefer `type` in all cases. Avoid inline types
- **Component Props**: Define Props for Astro components in the frontmatter explicitly using TypeScript interfaces.
  ```astro
  ---
  type Props = {
    title: string;
    description?: string;
  }
  const { title, description } = Astro.props;
  ---
  ```

### 3.2. Naming Conventions
- **Files**: Use `kebab-case` for file names and directories (e.g., `user-profile.ts`, `button-group.astro`) unless it is a specific framework convention (like React components in PascalCase if added later). Astro components should be `PascalCase.astro` (e.g., `Header.astro`, `Footer.astro`).
- **Variables & Functions**: Use `camelCase` (e.g., `fetchUserData`, `isLoggedIn`).
- **Interfaces & Types**: Use `PascalCase` (e.g., `UserData`, `AuthResponse`). Prefix interfaces with `I` ONLY if strictly required by local project patterns (usually discouraged in modern TS).
- **Constants**: Use `UPPER_SNAKE_CASE` for global constant values (e.g., `MAX_RETRY_COUNT`).

### 3.3. Imports & Exports
- **Order**: Group imports logically:
  1. Framework/Library imports (e.g., `astro`, `react`)
  2. Third-party packages
  3. Absolute project imports (if configured, e.g., `@/components/...`)
  4. Relative local imports (`../`, `./`)
- **Named vs. Default Exports**: Prefer named exports for utilities and functions to improve tree-shaking and refactoring. Astro components are default exports by nature of the `.astro` extension.

### 3.4. Formatting
- **Indentation**: 2 spaces.
- **Semicolons**: Use semicolons at the end of statements.
- **Quotes**: Use single quotes (`'`) for TS/JS strings. Use double quotes (`"`) for JSX/Astro HTML attributes.
- **Trailing Commas**: Add trailing commas in multiline object literals and arrays.

### 3.5. Styling (Tailwind CSS)
- **Utility-First**: Use Tailwind CSS utility classes directly in the `class` attribute of HTML/Astro elements.
- **Tailwind v4 Features**: Note that this project uses Tailwind CSS v4 (`@tailwindcss/vite`). Ensure you follow the v4 configuration and usage paradigms.
- **Component Extraction**: Extract complex or highly reused UI patterns into Astro components rather than relying solely on large string blocks of Tailwind classes or `@apply` directives.
- Prefer daisyUI over custom styles

### 3.6. Error Handling
- **Async/Await**: Prefer pattern await-to pattern and asserts over try/catch 
- **Graceful Degradation**: Ensure UI does not break on API failures. Provide fallback UI or error messages.
- **Descriptive Errors**: Throw descriptive error instances (`throw new Error('Specific message')`) instead of simple strings.

### 3.7. Astro-Specific Rules
- **Frontmatter**: Keep logic in the Astro component frontmatter (`---`) minimal. Move complex data fetching or transformation to separate `.ts` utility files.
- **Client Directives**: Use Astro's client directives (e.g., `client:load`, `client:idle`, `client:visible`) only when interactive JS is absolutely necessary. Prefer static HTML for performance.
- **Scoping**: By default, `<style>` tags in Astro components are scoped. Do not use global styles unless explicitly necessary (using `is:global`).

## 4. Agent Best Practices

- **Atomic Changes**: Keep PRs or task implementations focused. Don't mix formatting changes with logic updates.
- **Read First, Edit Later**: Always use your reading tools to analyze existing patterns in related files before creating new code.
- **Verify**: Before concluding a task, run `pnpm run build` to ensure no syntax errors or strict-mode violations were introduced.
- **Git**: Don't make commits
---
*End of AGENTS.md*
