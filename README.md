# THP-BMRI — News App

A native UIKit news reader on [newsapi.org](https://newsapi.org). You drill in from
**Categories → Sources → Articles → article web view**, with search, endless scrolling, and
proper loading / empty / error / timeout states throughout.

## Run it the first time

You need `brew install xcodegen cocoapods swiftlint`, then:

```bash
# 1. Add your newsapi.org key
cp Configs/Secrets.example.xcconfig Configs/Secrets.xcconfig   # then set NEWS_API_KEY

# 2. Generate the project and install dependencies
xcodegen generate
pod install

# 3. Open and run
open THP-BMRI.xcworkspace
```

The `.xcodeproj` and `.xcworkspace` are generated, so regenerate them with the two commands
above rather than committing them. Tests run with `⌘U`.

> newsapi.org's free plan only serves articles from a dev environment (the simulator is fine)
> and caps usage at 100 requests/day — enough to exercise the app.

## Architecture

Clean, layered, with **VIPER** for the screens. Dependencies point inward — the UI knows the
domain; the domain knows nothing else.

```
Presentation (VIPER: View · Interactor · Presenter · Entity · Router)
      │
      ▼
Domain      entities, use cases, repository protocols   ← pure Swift, no UIKit/network
      ▲
Data        DTOs, mappers, repositories (network-first + Realm cache)
      │
Core        HTTPClient (Alamofire behind a protocol), Logger, Cache, DI container
DesignSystem  shared -View components: shimmer, error/timeout, empty, liquid glass
```

- **Network** — everything talks to an `HTTPClient` protocol; only `AlamofireClient` imports
  Alamofire. Requests are built from value-type `Endpoint`s, time out at 15s, and every
  failure is normalised into a typed `NetworkError`.
- **Caching** — repositories are network-first with a Realm fallback, so going offline serves
  the last cached list instead of an error.
- **States** — one `StateContainerView` drives loading → content / empty / error for both list
  screens. The liquid-glass surface uses `UIGlassEffect` on iOS 26, falling back to a blur.

## App flow

1. **Onboarding** — first-run walkthrough (skipped afterwards via `UserDefaults`).
2. **Categories** — the seven NewsAPI categories (static domain list).
3. **Sources** — `/top-headlines/sources`. The API returns all at once, so search and endless
   scrolling are **client-side**.
4. **Articles** — `/everything`. Pagination and search are **server-side** (search debounced).
5. **Detail** — the article opens in a `WKWebView` with a progress bar and share.

## Conventions

- **Tooling** — XcodeGen + CocoaPods + SwiftLint (`…Screen` for screens, `…View` for
  components, 3-char min identifiers). netfox + FLEX (shake) in DEBUG only.
- **Tests** — Quick/Nimble cover the network/mappers/repositories and the presenters
  (states, filtering, both pagination styles), with the network and cache faked.
- **Git** — git-flow (`main` ← `develop` ← features) with conventional commits.
- **Deployment target: iOS 13.** The brief's "iOS 12" and "latest dependencies" conflict
  (current Alamofire/Quick/Nimble need iOS 13+); the liquid-glass component still degrades to a
  blur on 13.
