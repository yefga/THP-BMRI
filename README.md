# THP-BMRI — News App

A native UIKit news reader built on [newsapi.org](https://newsapi.org). You drill in
from categories, to sources, to articles, and read the full story in a web view —
with search, endless scrolling, and proper loading / empty / error / timeout states
throughout.

| Onboarding | Categories |
| --- | --- |
| First-run walkthrough with a liquid-glass CTA | Drill-down starts here |

## Getting started

You need Xcode, [XcodeGen](https://github.com/yonaskolb/XcodeGen),
[CocoaPods](https://cocoapods.org), and [SwiftLint](https://github.com/realm/SwiftLint)
(`brew install xcodegen cocoapods swiftlint`).

```bash
# 1. Add your newsapi.org key
cp Configs/Secrets.example.xcconfig Configs/Secrets.xcconfig
#    then edit Configs/Secrets.xcconfig and set NEWS_API_KEY

# 2. Generate the Xcode project and install dependencies
xcodegen generate
pod install

# 3. Open the workspace and run
open THP-BMRI.xcworkspace
```

The `.xcodeproj` (XcodeGen) and `.xcworkspace` (CocoaPods) are generated artifacts and
aren't committed — regenerate them with the two commands above. Run the unit tests with
`⌘U`, or from the command line:

```bash
xcodebuild -workspace THP-BMRI.xcworkspace -scheme THP-BMRI \
  -destination 'platform=iOS Simulator,name=iPhone SE (3rd generation),OS=16.0' test
```

> **About the data:** newsapi.org's free *developer* plan only serves the `/everything`
> endpoint from a development environment (the simulator is fine) and caps usage at
> 100 requests/day. That's plenty for exercising the app, but it's why this is a dev build.

## How the app is put together

The codebase is split into clear layers so responsibilities don't bleed into each other.
Dependencies always point *inward* — the UI knows about the domain, the domain knows about
nothing else.

```
Presentation (VIPER screens)  ─┐
                               ├─► Domain (entities, use cases, repository protocols)
Data (DTOs, mappers, repos) ───┘        ▲
        │                               │
        └──► Core (network, logger, cache, DI) ◄── implements the domain's protocols
DesignSystem  →  reusable -View components shared by every screen
```

### Domain — the part that doesn't care about UIKit or the network

Plain Swift: `Category`, `NewsSource`, `Article`, the repository *protocols*, and the use
cases (`FetchSources`, `FetchArticles`, …). This is the vocabulary of the app, and it's
trivially testable because it has no dependencies.

### Data — turning JSON and Realm into domain entities

DTOs mirror NewsAPI's JSON exactly, mappers translate them into entities (dropping the junk
the API sometimes returns, like `[Removed]` articles), and the repositories implement the
domain protocols. Each repository is **network-first with a Realm fallback**: a good response
is cached, and if you later go offline you get the cached list instead of an error.

### Core — the shared machinery

- **Clean network service.** Everything talks to an `HTTPClient` protocol; only
  `AlamofireClient` imports Alamofire. It builds requests from value-type `Endpoint`s,
  enforces a 15-second timeout, attaches the API key from build config, and normalises every
  Alamofire/`URLError` into a typed `NetworkError` (`.timeout`, `.noConnection`,
  `.unauthorized`, `.rateLimited`, …). Nothing above this layer ever sees Alamofire.
- **Logger.** A small `Log` facade over `os.Logger` (with an `os_log` fallback), split into
  app / network / data / interface categories.
- **Cache.** A `CacheService` protocol with a Realm implementation, kept behind the protocol
  so it stays swappable (and fakeable in tests).
- **DI.** `AppContainer` is the composition root — it builds the client, cache, repositories
  and use cases once and vends them to the screen builders.

### Presentation — VIPER, one module per screen

Each screen is a VIPER module: **View** (a `…Screen` view controller), **Interactor**
(business logic via use cases), **Presenter** (presentation logic), **Entity** (the domain
types), and **Router** (navigation). A small `Builder` wires them together using the
`AppContainer`. The View is dumb and only knows its `Presenter`; the Presenter is the one
under test.

### Design system — the shared look and the state handling

Reusable components live here: a custom `ShimmerView`/`SkeletonListView` for loading, an
`ErrorView` (with a dedicated **timeout** variant), an `EmptyView`, a `LoadingFooterView`
for pagination, and a `GlassBackgroundView` for the **liquid-glass** look. The glass uses
the real `UIGlassEffect` on iOS 26 and falls back to a `UIBlurEffect` on older systems.

The four list states (loading → content / empty / error) are centralised in one
`StateContainerView`, so the Sources and Articles screens stay tiny and behave identically.

## The flow, screen by screen

1. **Onboarding** — a first-run walkthrough (skipped on later launches via a `UserDefaults`
   flag). The "Get Started" button sits on a liquid-glass surface.
2. **Categories** — the seven NewsAPI categories, rendered from a static domain list (no
   network call). Tap one to drill in.
3. **Sources** — `GET /top-headlines/sources?category=…`. NewsAPI returns the whole list in
   one shot, so here **search is a local filter** and **endless scrolling is client-side
   paging** over the filtered array.
4. **Articles** — `GET /everything?sources=…`. This endpoint paginates and searches
   server-side, so the presenter accumulates pages and tracks how many results remain;
   search is **debounced** so we don't fire a request per keystroke. A spinner footer shows
   while the next page loads.
5. **Article detail** — the article opens in a `WKWebView` with a progress bar and a share
   button, plus a graceful error state if the page can't load.

**Positive and negative cases** are handled throughout: offline → cached results or an error
view with retry; timeout → its own dedicated design; empty category or no search matches →
an empty view; an invalid/uninvited API key → an unauthorized error view.

## Testing

[Quick/Nimble](https://github.com/Quick/Quick) specs cover the layers with the most logic:
endpoint building and `NetworkError` mapping, the DTO→entity mappers, repository
cache-fallback behaviour, and the Sources/Articles/Categories **presenters** (loading →
content/empty/error, local filtering, and both client- and server-side pagination). The
network and cache are faked, so the suite runs in milliseconds.

## Conventions & tooling

- **Project & deps:** XcodeGen (`project.yml`) defines the targets; CocoaPods manages
  dependencies. Both the `.xcodeproj` and `.xcworkspace` are generated.
- **Naming (per the brief):** screens are suffixed `…Screen`, reusable components `…View`;
  identifiers are at least 3 characters. Enforced by SwiftLint (`.swiftlint.yml`), which also
  runs as a build phase.
- **Debugging:** in DEBUG builds, [netfox](https://github.com/kasketis/netfox) records network
  traffic and [FLEX](https://github.com/FLEXTool/FLEX) opens on a **shake** for UI inspection.
- **Git:** git-flow (`main` ← `develop` ← feature branches) with concise conventional commits.

### A note on the deployment target

The brief asks for "minimum iOS 12.0" *and* "latest dependencies" — and those pull in
opposite directions, since the current Alamofire / Quick / Nimble require iOS 13+. I went
with **iOS 13.0** to keep the dependencies current. The liquid-glass component still degrades
gracefully; on iOS 13 its fallback is a standard blur.
