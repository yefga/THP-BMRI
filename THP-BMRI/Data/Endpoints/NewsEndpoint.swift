//
//  NewsEndpoint.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// The two NewsAPI endpoints this app uses, expressed as `Endpoint` values.
/// Keeping the path/query knowledge in one place makes the repositories read
/// like prose.
enum NewsEndpoint {

    /// Sources for a category. NewsAPI returns the full list in one shot (no
    /// server paging), so the Sources screen paginates and filters client-side.
    static func sources(category: String) -> Endpoint {
        Endpoint(
            path: "/top-headlines/sources",
            queryItems: [URLQueryItem(name: "category", value: category)]
        )
    }

    /// Articles for a source, with real server-side pagination and optional
    /// full-text search via `q`.
    static func everything(request: ArticlesRequest) -> Endpoint {
        var items = [
            URLQueryItem(name: "sources", value: request.sourceId),
            URLQueryItem(name: "page", value: String(request.page)),
            URLQueryItem(name: "pageSize", value: String(request.pageSize)),
            URLQueryItem(name: "sortBy", value: "publishedAt"),
            URLQueryItem(name: "language", value: "en")
        ]
        if let query = request.query, !query.isEmpty {
            items.append(URLQueryItem(name: "q", value: query))
        }
        return Endpoint(path: "/everything", queryItems: items)
    }
}
