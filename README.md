# Showdown Montana — The 1930s (design mock-up)

Six static pages on the founding era of Kings Hill / Showdown Montana, each in a
different design idiom of the period. Built from the project knowledge base in
`Showdown-KB/`; every date and name carries a source.

## Deploying

Cloudflare Pages, no build step required.

| Setting | Value |
|---|---|
| Framework preset | None |
| Build command | *(leave empty)* |
| Build output directory | `dist` |

`dist/` is committed, so Cloudflare serves it directly.

## Rebuilding dist

`dist/` is generated from the source pages in the repo root by `build.sh`, which
copies the photographs out of the archive and resizes them to 1600px. It uses
macOS `sips`, so run it locally — not on the Cloudflare builder.

```bash
./build.sh
```

Original scans are never modified.
