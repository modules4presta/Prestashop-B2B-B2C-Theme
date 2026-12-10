# Performance

Lighthouse 13.5.0 on [demo.modules4presta.io](https://demo.modules4presta.io), theme 1.0.1, 30 November 2026. Median of three runs per page; the phone runs use Lighthouse's default mobile emulation with a throttled network and CPU.

PageSpeed Insights for the home page, 1 December 2026:

| Phone | Desktop |
|---|---|
| ![PageSpeed Insights on a phone: Performance 99, Accessibility 100, Best Practices 100, SEO 100, LCP 2.1 s, TBT 20 ms, CLS 0](screenshots/pagespeed-home-mobile.webp) | ![PageSpeed Insights on a desktop: Performance 99, Accessibility 100, Best Practices 100, SEO 100, LCP 0.8 s, TBT 20 ms, CLS 0.018](screenshots/pagespeed-home-desktop.webp) |

## Phone

| Page | Performance | Accessibility | Best Practices | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Home | 93 | 100 | 100 | 100 | 3.1 s | 0 | 122 ms |
| Category listing | 85 | 100 | 100 | 100* | 4.4 s | 0 | 20 ms |
| Product page | 92 | 100 | 100 | 100* | 3.3 s | 0 | 40 ms |
| Cart | 95 | 100 | 100 | 100* | 3.0 s | 0 | 22 ms |
| Blog post | 91 | 100 | 100 | 100* | 3.5 s | 0 | 19 ms |

## Desktop

| Page | Performance | Accessibility | Best Practices | SEO | LCP | CLS | TBT |
|---|---|---|---|---|---|---|---|
| Home | 99 | 100 | 100 | 100 | 0.8 s | 0.02 | 0 ms |
| Category listing | 100 | 100 | 100 | 100* | 0.5 s | 0.01 | 0 ms |
| Product page | 100 | 100 | 100 | 100* | 0.7 s | 0.01 | 0 ms |
| Cart | 98 | 100 | 100 | 100* | 1.1 s | 0 | 0 ms |
| Blog post | 98 | 100 | 100 | 100* | 1.0 s | 0 | 0 ms |

\* Without the "Page is blocked from indexing" audit. The theme adds `noindex` to no page; the demo store keeps its sample catalogue out of search results with its own demo module.

## What makes it fast

- The LCP image is preloaded and the critical CSS is inlined in the page head.
- Every thumbnail is served as WebP with a JPEG fallback. With the image size limit in M4P Core switched on, no product image file exceeds 200 KB.
- Scripts that are not needed for the first view wait for the first interaction.
- Every image carries its dimensions, so the layout does not shift while the page loads.
