# Lingui 6 in a Vite 8 single-page app

A small experiment for [react-nestjs-boilerplate](https://github.com/pasaweez/react-nestjs-boilerplate). Question: does Lingui 6.13.0 work with Vite 8, TanStack Router and Vitest without a Babel plugin, and which check finds a catalog that is out of date?

Result: it works. No single check is enough, so the boilerplate runs both `lingui check sync` and `lingui check missing`.

<p align="center"><img src="docs/showcase/checks.gif" width="700" alt="In a terminal: the Thai text of the message Email is empty. lingui check sync passes with exit 0. lingui check missing finds one missing translation and stops with exit 1."></p>

The clip and the second cell of `check sync` are from 2026-12-30. The rest was measured on 2026-12-25 with Node 26.15.1 on macOS. An AI agent wrote the code and the Thai text. Nobody reviewed the Thai text.

## Which check finds what

| Command | Code changed, catalog not updated | One translation missing |
| --- | --- | --- |
| `lingui check sync --clean` | exit 1 | exit 0 |
| `lingui check missing` | exit 0 | exit 1 |
| `lingui compile --strict` | exit 0 | exit 1 |
| `vite build` with `failOnMissing: true` | exit 0 | exit 1 |

## Other results

- **Dev server.** With `failOnMissing: true`, one missing translation makes the dev server answer 500 for the whole catalog. Turn it on for the build only.
- **Vitest.** A separate `vitest.config.ts` needs the Lingui plugin and a setup file that loads a locale. Without the plugin, a test that imports a macro fails to load.
- **Startup.** With the catalog loaded before the first render, a Thai browser never showed English. When the catalog request failed, the page stayed blank, so the failure needs its own handler.
- **Size.** With 36 messages, all JavaScript files together grew by 16,293 bytes (11,500 with gzip). This patch splits the entry into 11 files, so part of the gzip growth is from the split.
- **Oxlint.** Version 1.98.0 loads `eslint-plugin-lingui` 0.17.1. The rule `no-unlocalized-strings` gave 36 errors in 2 files with its default options, many of them false.

## Try it

```sh
git clone https://github.com/pasaweez/react-nestjs-boilerplate.git
git clone https://github.com/pasaweez/lingui-vite-spike.git
cd react-nestjs-boilerplate
git switch --detach 58c1345
git apply ../lingui-vite-spike/spike.patch
pnpm install --no-frozen-lockfile
pnpm turbo run typecheck test build --filter=@repo/web
```

The patch changes the sign-in page, the consent texts and the layout. It is not kept up to date. The finished version is in the boilerplate.
