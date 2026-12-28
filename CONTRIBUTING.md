# Contributing to @kero-lab/ui

Shared React component library used by KeroHub and RemHub.

**First read [how we work together](https://github.com/kero-lab/.github/blob/main/HOW_WE_WORK.md).** Work the way you like: by hand or with an AI, with any editor and any git tool. First time? [Start here](https://github.com/kero-lab/.github/blob/main/START.md) has a message to paste into your AI app.

## Quick Start

This repo is public, so you need no invite and no token. Fork it on GitHub, then:

```bash
git clone https://github.com/<you>/ui.git
cd ui
bun install
bun run storybook
```

Storybook opens at `http://localhost:6006` and shows every component. `npm install` and `npm run …` work as well.

```bash
bun run typecheck
bun run test:unit
```

These two run on your pull request too. `bun run test` also tests the components in a real browser; run `bunx playwright install chromium` once before it (on Linux with `--with-deps`).

## How a change goes in

1. Make a branch in your fork and open a pull request. Say in plain words what is different, with a picture if it looks different.
2. The typecheck and the unit tests run by themselves. **Details** at the bottom of the pull request shows why one failed.
3. Ara decides, and merges it. A merge changes nothing on a site yet: Ara then makes a new version, and KeroHub and the others move to it.

Something annoying about how this works? [Tell us](https://github.com/kero-lab/ui/issues/new?template=friction.yml), one sentence is fine.

## Adding a Component

1. Create the component in `src/components/`
2. Export it from `src/index.ts`
3. Add a Storybook story in the same directory
4. Run `bun run typecheck` to verify

## Tech Stack

- React 19
- Radix UI primitives
- Tailwind CSS 4
- Storybook 10
- Vitest for testing
