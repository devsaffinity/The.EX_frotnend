# Public web pages for the stores

Three pages the App Store and Play Console require as publicly reachable URLs, plus the
screenshots the deletion page embeds.

```
privacy.html         →  /privacy.html
delete-account.html  →  /delete-account.html
support.html         →  /support.html
assets/              →  /assets/
```

## Deploying

Drop all four items into the root of the-ex-web (the Vercel site that already serves
`applynow.html`), keeping `assets/` as a folder beside the HTML. The pages link to each
other with relative paths, so they work on any host without edits.

The resulting URLs are what go into the stores:

| Store field | URL |
|---|---|
| Privacy policy (App Store + Play) | `https://the-ex-web.vercel.app/privacy.html` |
| Support URL (App Store) | `https://the-ex-web.vercel.app/support.html` |
| Account deletion (Play Data safety) | `https://the-ex-web.vercel.app/delete-account.html` |

## Why not the Claude artifact links

These pages were first published as Claude artifacts. Google's Data safety form fetched
one and got **403** — the crawler cannot reach claude.ai, shared link or not, and the
console warns that an unreachable URL can fail review. A human Apple reviewer would
probably have loaded them, but Google's automated check will not, so both stores now point
at the client's own domain instead.

## After deploying, check

Open each URL in a private browser window and confirm it loads with no sign-in. That is
exactly what the reviewer's crawler does.
