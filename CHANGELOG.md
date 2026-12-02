# Changelog

All notable changes to Deetz are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and versions follow [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [0.5.1] - December 1, 2026

### Added
- `npm run package` now runs the full end-to-end suite against the files inside the built zip, and deletes the zip if anything fails or if any file or folder starts with `_`.
- New checks in that suite: a scan finishes in under 4 seconds, makes at most 45 requests, never requests anything that returns 404, and never guesses `readme.txt` paths. Plugins listed in the site's `/wp-json/` index are now tested too.

### Removed
- **Plugin version lookups from `readme.txt`.** Deetz guessed up to six `readme.txt` locations per WordPress plugin, so a site with 40 plugins got dozens of 404 requests, errors in its console and a scan of 30 seconds or more, and a security plugin could read the traffic as a scan. Deetz now makes one request to the site's own `/wp-json/` index and takes versions only from what the page loads.

## [0.5.0] - December 1, 2026

### Fixed
- Rescans no longer count Deetz's own requests (`readme.txt`, `/wp-json/`, theme `style.css`) as files the page loaded. Before, a plugin Deetz only looked up could show as found.
- The "Updated" time beside Rescan no longer takes room from the site name once it fades. Hover over Rescan to see it.

## [0.4.0] - December 1, 2026

### Added
- **WordPress plugins from the REST API:** Deetz reads the site's public `/wp-json/` index and lists every plugin that registers routes there, including ones that load nothing on the page (on taoti.com: Redirection, Safe SVG, Duplicate Post, WP 2FA, Regenerate Thumbnails and a custom security plugin). Evidence shows the namespace.
- **WordPress plugin fingerprints in the REST index:** beyond route namespaces, Deetz reads the post statuses, meta keys and fields plugins add to `/wp-json/`, with a match count. Finds Advanced Custom Fields (`acf-disabled`, `_acf_changed`), Duplicate Post, Yoast SEO and Yoast SEO Premium, Rank Math, All in One SEO, SEOPress, Elementor, Beaver Builder, WPML, Polylang, The Events Calendar, WooCommerce, Complianz and Gravity Forms.
- **Stack summary:** the Stack tab opens with the named stack the detections add up to (LAMP, LEMP, Ruby on Rails, Django, .NET, Jamstack or Node.js). Click it for a one-line reason and a link to learn more.
- **Resize from any edge or corner** of the panel.
- **More plugin versions:** for WordPress plugins whose version the page doesn't show, Deetz reads the version from the plugin's public `readme.txt`.
- Scrolling over the panel no longer scrolls the page behind it, even at the top or end of the list.
- **Parent and child rows:** in the All tab, a CMS's theme, plugins and apps are nested under it (WordPress, Shopify, Craft CMS) as a tree: a curved connector to each child, a count where the branch starts, and slightly smaller text for children.
- **Ad blocker warning:** when an ad blocker or privacy extension hides a test ad or stops the page's scripts from loading, an amber "Scan Limited" notice appears at the top of the All and Services tabs. Click it for what was blocked and what to do.
- **Chat and chatbot widgets:** Zoho SalesIQ, plus Zoho CRM, PageSense, Forms and Campaigns, JivoChat, Pure Chat, Kommunicate, Landbot, Podium, Birdeye, HelpCrunch, Chaport, Trengo, Gladly, Ada, Salesforce Chat, Dynamics 365 Chat, Twilio Flex Webchat, Comm100, SnapEngage, LiveAgent, Sprinklr, Tiledesk, Zowie, Yellow.ai, Haptik, Verloop, ManyChat, ChatBot, Botsonic, CustomGPT, Microsoft Bot Framework Web Chat, Dialogflow Messenger, IBM watsonx Assistant, Facebook Customer Chat and WhatsApp chat links. HubSpot is also detected from its chat script.
- Late-load detection also rescans when a page adds a custom element, such as a chat widget's `<df-messenger>`.
- Rules for Regenerate Thumbnails and WP 2FA.
- **Local files:** clicking Deetz on a `file://` page without file access now opens a popup that explains Chrome's **Allow access to file URLs** setting, with a button that opens it. With access on, the panel scans the page and notes that it's a local file, with no server, headers or hosting to detect.

### Fixed
- Clicking Deetz on a page Chrome won't let extensions into (a local file without file access, `chrome://` pages, the New Tab page, the Chrome Web Store) did nothing. It now opens a popup that says why.
- Local files each keep their own "new / gone" history instead of sharing one.
- Yoast SEO Premium sites showed the Premium version as Yoast SEO's version. It now shows Yoast SEO's own version, tagged Premium.

### Changed
- Headings and category names use title case (for example, "JavaScript Libraries", "Gone Since Last Scan").
- The "new since" notice is replaced by a small "Updated" time beside the Rescan button. It fades after a few seconds and comes back on hover. New rows still get a dot, and removed ones are listed under "Gone Since Last Scan".
- Tree lines under a parent are a solid color, so overlapping segments no longer look darker.

### Removed
- The "Every technology Deetz found on this page." line under the All tab.

## [0.3.0] - November 18, 2026

### Added
- **Coverage more than doubled: 395 → 951 rules** across 20 categories. New: advertising and affiliate networks (with AdSense publisher IDs), 75+ Shopify apps by name, email-signup and marketing automation, personalization and A/B testing, reviews, support chat, search, forms, payments and buy-now-pay-later, accessibility overlays, consent APIs (IAB TCF, US Privacy, GPP, Google Consent Mode), bot protection, auth providers, error tracking, maps, media and social embeds, icon sets, UI kits, editors, charts, animation, state management, i18n, realtime and collaboration, API docs, AI/ML SDKs and client-side AI APIs, long-tail CMSs and site builders, AWS services, more servers, and site-verification tags.
- **Any Shopify app**, named or not: scripts on a Shopify store from hosts no rule recognizes are listed as Shopify apps.
- **Hostname detection** (`pagehost` matcher): `*.pages.dev`, `*.workers.dev`, `*.vercel.app`, `*.netlify.app`, `*.github.io`, `*.web.app`, `*.myshopify.com`, `*.lovable.app`, `*.replit.app`, `*.claude.site`, and more.
- New **Advertising & affiliate** and **AI & ML** categories.
- Store assets redesigned: page source in the background, a red scan beam across the frame, detection chips on the scanned lines, and headline-led screenshots.
- Repository and store readiness: README, privacy policy, contributing guide, third-party notices, MIT license.
- `npm test`: an end-to-end suite that loads the unpacked extension into Chromium and checks detections on WordPress, Next.js, Craft CMS, Shopify, Expo and kitchen-sink fixture sites, plus late-load detection and the Activity log (116 checks).
- `npm run package`: builds `dist/deetz-<version>.zip` for the Chrome Web Store with only the runtime files.
- `npm run icons`: re-renders every icon PNG from the SVG masters in `design/`.

### Changed
- The 128 px icon now has 16 px of transparent padding around 96 px of artwork, per Chrome Web Store guidelines.

### Fixed
- "ES modules" is now detected even when a page has very little JavaScript.
- Search results labeled the page's HTML "/%20%20(HTML)"; it now reads "Page HTML".

## [0.2.0] - November 18, 2026

### Added
- **Bundle analysis.** Deetz reads the page's own JavaScript and CSS files and finds libraries inside them: supabase-js and its version, React DOM's exact version, React Native Web, Reanimated, expo-image, AsyncStorage, Zod, Redux, Zustand, TanStack Query and Table, Axios, Sentry, PostHog, Firebase, Stripe, Clerk, Auth0, and more.
- **Language and build detection:** JavaScript language level (ES2015 to ES2022+, with the features found), ES modules, and the bundler (Metro, webpack, Vite, Turbopack, Babel output).
- **Source maps:** when a site publishes them, every npm package and the source language (TypeScript, Vue, Svelte, Astro, JSX, Sass, MDX) is listed.
- **Fonts in use** from `document.fonts`, with weights and whether each is self-hosted, from Google Fonts, or from Adobe Fonts.
- **Security headers** as their own items (HSTS with max-age, CSP directive count, X-Frame-Options, and others).
- **API routes** the page calls or its code references, and the hosts its code talks to. Vercel Functions, Vercel BotID and Envoy detection.
- **Supabase details from real traffic:** tables queried, Auth (signed in), Storage, Realtime and Edge Functions.
- **Activity tab (Watch mode):** live log of network calls and form submits with method, path, status, timing and field names (never values).
- **Late-load detection:** while the panel is open, scripts, stylesheets and iframes added later (tag managers, analytics, widgets) trigger a quiet rescan, and the footer says what was found.
- **Source code search** across the HTML and every file Deetz read, with Case, Whole word and Regex options.
- **Light and dark themes** (System / Light / Dark) and a resizable panel (bottom edge, left edge, corner; double-click to reset).
- **Toolbar icon** that follows Chrome's light or dark mode, and a count badge drawn into the icon in shadcn style.

### Changed
- New interface built on shadcn/ui's design system (neutral tokens, Tabs, Badge, Button, Input, Checkbox, Alert, DropdownMenu) with Lucide icons. Tabs: All, Stack, Plugins, Services, Hosting, Security, Page, Activity, with Search pinned on the right.
- Collapsed rows stay on one line; tags, "via" and evidence appear when a row is opened.
- "New" and "gone" are compared with your previous visit to the site, not with the previous scan, so late-loading tags aren't reported as gone.
- The panel sits in the browser's top layer, so page zoom, transforms or modals can't shift, clip or cover it.
- New icons: a scanner viewfinder over a browser window, as a Material-style toolbar glyph and a full-color icon.

### Fixed
- Toolbar icon paths failed to load from the service worker ("Failed to set icon").
- On Chrome pages that extensions can't access, Deetz no longer shows a "–" badge; the tooltip explains instead.

## [0.1.0] - November 17, 2026

### Added
- First version: a floating, draggable, minimizable "Web Application Specifications" panel in a closed Shadow DOM.
- About 360 detection rules across CMSs (WordPress, Craft CMS, Drupal, Ghost, Strapi, Payload, Directus and more), headless content sources, frameworks, libraries, UI kits, fonts, analytics, marketing tags, widgets, privacy tools, servers, hosting and build tools.
- Evidence for every detection: the URL, selector, header, cookie, global or file banner that matched, and where the version came from.
- Any WordPress plugin or theme detected from its folder, including must-use plugins and Bedrock layouts; the theme's real name, version and author from `style.css`.
- Provenance ("via Gravity Forms", "via WordPress core", "via ajax.googleapis.com").
- WordPress's own `?ver=` value is no longer reported as other assets' version.
- Watch mode, rescan, copy as Markdown or JSON, per-site new/gone tracking, and a signed-in WordPress notice.

[Unreleased]: https://github.com/jodriscoll/chrome-ext-deetz/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/jodriscoll/chrome-ext-deetz/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/jodriscoll/chrome-ext-deetz/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/jodriscoll/chrome-ext-deetz/releases/tag/v0.1.0
