# Docs

This directory holds the sample documents that the Markdown lint and format
checks run against. Every `*.md` file under `docs/` is checked, including this
one.

## Files

- [`example.en.md`](example.en.md): English sample, used to exercise the typos,
  markdownlint, and textlint rules on English text.
- [`example.ja.md`](example.ja.md): Japanese sample for the Japanese textlint
  rules. These are the technical writing and spacing presets.

## Using the samples

Run the checks from the repository root. See the [root README](../README.md)
for setup and the Git hooks.

```sh
bun run lint:docs
bun run format:docs
```

When you change a lint rule or a dependency version, run `bun run lint:docs`.
Then review the diagnostics on these samples. If a rule needs a case the
existing files do not cover, add a new sample and list it above.
