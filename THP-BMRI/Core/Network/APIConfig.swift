//
//  APIConfig.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Reads the API base URL and key from the build configuration (Info.plist keys
/// fed by `Configs/*.xcconfig`). Nothing secret is hard-coded in source.
struct APIConfig {

    let baseURL: URL
    let apiKey: String

    static let shared = APIConfig()

    init(bundle: Bundle = .main) {
        let urlString = bundle.object(forInfoDictionaryKey: "NewsAPIBaseURL") as? String ?? ""
        // swiftlint:disable:next force_unwrapping
        let fallbackURL = URL(string: "https://newsapi.org/v2")!
        self.baseURL = URL(string: urlString) ?? fallbackURL
        self.apiKey = bundle.object(forInfoDictionaryKey: "NewsAPIKey") as? String ?? ""

        if apiKey.isEmpty || apiKey == "your_newsapi_org_key_here" {
            Log.network.error("NEWS_API_KEY is not set — copy Configs/Secrets.example.xcconfig and add your key.")
        }
    }
}
