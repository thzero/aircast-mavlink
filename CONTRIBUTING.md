# Contributing

## Setup

```bash
npm install
```

Requires Node.js >= 18 (CI runs 20.x and 22.x). `prepare` installs the lefthook pre-commit hooks automatically.

## Where the code comes from

Almost everything under `src/generated/` is **generated**, not hand-written. The dialects (`common`, `ardupilotmega`, `minimal`, `standard`) are generated from the official [MAVLink XML definitions](https://github.com/mavlink/mavlink), pinned to the exact commit in `package.json`'s `mavlinkCommit` field. Never bump that commit casually — regenerating against a newer MAVLink changes every generated file. If the pin is wrong, say so and let the maintainer decide.

```bash
npm run generate      # regenerate all dialects (gen:all)
npm run gen:common    # regenerate a single dialect
```

The generator itself lives in `src/cli.ts` (run via `bun`) — that's what you touch if the output needs to change shape, not the generated files directly.

Hand-written code lives in `src/core/` (frame parsing, CRC, codec, parser/serializer base classes) — that's almost certainly where a bug fix or feature belongs.

## Build

```bash
npm run build   # clean -> generate -> rollup bundle + type declarations
```

## Test

```bash
npm test                # jest
npm run test:coverage   # coverage, excludes src/generated/**
npm run typecheck       # tsc --noEmit
npm run lint            # eslint src/**/*.ts
```

Run the tests that cover what you changed before pushing — `npm test` is fast enough to run in full, but if you only touched `src/core/`, there's no need to regenerate dialects first.

## Before committing

Lefthook runs eslint --fix, prettier, and typecheck on staged files. Don't skip it with `--no-verify` — if a hook fails, fix the underlying issue.

## Conventions

- Commits use conventional-commit prefixes (`feat!:`, `fix:`, `perf:`, `chore:`, `docs:`, `ci:`) — `!` marks a breaking change.
- Public API changes are breaking by default (this library is type-heavy; changing an exported shape breaks consumers' type narrowing). Use `feat!:` and bump accordingly.
- Keep generated output tree-shakeable: new messages/constants should be importable individually, not just via the dialect barrel.

## Releasing

`npm run release:patch|minor|major` bumps the version, pushes the tag, and creates a GitHub release. CI (`.github/workflows/publish.yml`) handles the npm publish from there.
