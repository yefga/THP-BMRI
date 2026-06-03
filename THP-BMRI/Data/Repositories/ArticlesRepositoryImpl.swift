//
//  ArticlesRepositoryImpl.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Articles repository. The first unfiltered page is cached per source for an
/// instant/offline first paint; deeper pages and search results always hit the
/// network since they're effectively unbounded.
final class ArticlesRepositoryImpl: ArticlesRepository {

    private let client: HTTPClient
    private let cache: CacheService

    init(client: HTTPClient, cache: CacheService) {
        self.client = client
        self.cache = cache
    }

    @discardableResult
    func fetchArticles(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable {
        let isFirstUnfilteredPage = request.page == 1 && (request.query?.isEmpty ?? true)

        return client.request(NewsEndpoint.everything(request: request), decode: ArticlesResponseDTO.self) { [cache] result in
            switch result {
            case .success(let dto):
                let articles = ArticleMapper.map(dto.articles)
                if isFirstUnfilteredPage {
                    cache.saveArticles(articles, sourceId: request.sourceId)
                }
                completion(.success(ArticlePage(articles: articles, totalResults: dto.totalResults)))
            case .failure(let error):
                let cached = cache.loadArticles(sourceId: request.sourceId)
                if error.isConnectivity, isFirstUnfilteredPage, !cached.isEmpty {
                    Log.data.info("Serving \(cached.count) cached articles for \(request.sourceId) (offline)")
                    completion(.success(ArticlePage(articles: cached, totalResults: cached.count)))
                } else {
                    completion(.failure(error))
                }
            }
        }
    }
}
