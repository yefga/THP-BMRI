//
//  Repositories.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Abstractions the domain owns; the data layer implements them. Use cases depend
/// on these, never on networking or Realm, which keeps the domain pure and the
/// whole stack fakeable in tests.

protocol SourcesRepository {
    @discardableResult
    func fetchSources(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    ) -> Cancellable
}

struct ArticlesRequest: Equatable {
    let sourceId: String
    let query: String?
    let page: Int
    let pageSize: Int

    init(sourceId: String, query: String? = nil, page: Int = 1, pageSize: Int = 20) {
        self.sourceId = sourceId
        self.query = query
        self.page = page
        self.pageSize = pageSize
    }
}

protocol ArticlesRepository {
    @discardableResult
    func fetchArticles(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable
}
