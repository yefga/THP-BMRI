//
//  Endpoint.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// A value-type description of a single request: where it goes and how. It owns
/// no networking — the `HTTPClient` turns it into a `URLRequest`. Keeping this
/// dumb and `Equatable` makes endpoints trivial to assert in tests.
struct Endpoint: Equatable {

    let path: String
    let method: HTTPMethod
    let queryItems: [URLQueryItem]
    let headers: [String: String]
    let timeout: TimeInterval

    init(
        path: String,
        method: HTTPMethod = .get,
        queryItems: [URLQueryItem] = [],
        headers: [String: String] = [:],
        timeout: TimeInterval = 15
    ) {
        self.path = path
        self.method = method
        self.queryItems = queryItems
        self.headers = headers
        self.timeout = timeout
    }

    /// Builds the absolute URL by appending `path` and query items to a base URL.
    func url(relativeTo baseURL: URL) -> URL? {
        let trimmed = path.hasPrefix("/") ? String(path.dropFirst()) : path
        guard var components = URLComponents(
            url: baseURL.appendingPathComponent(trimmed),
            resolvingAgainstBaseURL: false
        ) else { return nil }

        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }
        return components.url
    }
}
