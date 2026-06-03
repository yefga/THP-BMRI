# THP-BMRI — News App

A native UIKit news reader built on [newsapi.org](https://newsapi.org). You drill in
from categories, to sources, to articles, and read the full story in a web view —
with search, endless scrolling, and proper loading / empty / error / timeout states
throughout.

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
are not committed — regenerate them with the two commands above.

> **Note on the data:** newsapi.org's free *developer* plan only serves the `/everything`
> endpoint from a development environment (the simulator is fine) and caps usage at
> 100 requests/day. That's plenty for exercising the app, but it's why this is a dev build.

## Documentation

Architecture and app flow are written up below as the code lands.
