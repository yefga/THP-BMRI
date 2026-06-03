//
//  PresentationDoubles.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
@testable import THP_BMRI

// Shared fakes for the presenter specs. Each captures what the presenter asked it
// to do so tests can make plain assertions.

final class FakeSourcesView: SourcesViewProtocol {
    private(set) var states: [String] = []
    private(set) var displayed: [NewsSource] = []
    private(set) var hasMore = false
    private(set) var lastEmptyTitle: String?
    private(set) var lastError: NetworkError?

    func display(_ sources: [NewsSource], hasMore: Bool) {
        displayed = sources
        self.hasMore = hasMore
    }

    func showState(_ state: ListState) {
        switch state {
        case .loading: states.append("loading")
        case .content: states.append("content")
        case .empty(_, let title, _): states.append("empty"); lastEmptyTitle = title
        case .failure(let error): states.append("failure"); lastError = error
        }
    }
}

final class FakeSourcesInteractor: SourcesInteractorProtocol {
    var result: Result<[NewsSource], NetworkError> = .success([])
    private(set) var requestedCategory: String?

    func fetchSources(category: String, completion: @escaping (Result<[NewsSource], NetworkError>) -> Void) {
        requestedCategory = category
        completion(result)
    }
}

final class FakeSourcesRouter: SourcesRouterProtocol {
    private(set) var routedSource: NewsSource?
    func routeToArticles(source: NewsSource) { routedSource = source }
}

final class FakeArticlesView: ArticlesViewProtocol {
    private(set) var states: [String] = []
    private(set) var displayed: [Article] = []
    private(set) var hasMore = false
    private(set) var loadingMoreEvents: [Bool] = []
    private(set) var lastError: NetworkError?

    func display(_ articles: [Article], hasMore: Bool) {
        displayed = articles
        self.hasMore = hasMore
    }

    func showState(_ state: ListState) {
        switch state {
        case .loading: states.append("loading")
        case .content: states.append("content")
        case .empty: states.append("empty")
        case .failure(let error): states.append("failure"); lastError = error
        }
    }

    func setLoadingMore(_ isLoading: Bool) {
        loadingMoreEvents.append(isLoading)
    }
}

final class FakeArticlesInteractor: ArticlesInteractorProtocol {
    var handler: ((ArticlesRequest) -> Result<ArticlePage, NetworkError>)?
    private(set) var requests: [ArticlesRequest] = []

    @discardableResult
    func fetchArticles(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable {
        requests.append(request)
        completion(handler?(request) ?? .success(ArticlePage(articles: [], totalResults: 0)))
        return NoopCancellable()
    }
}

final class FakeArticlesRouter: ArticlesRouterProtocol {
    private(set) var routedArticle: Article?
    func routeToDetail(article: Article) { routedArticle = article }
}

// MARK: - Builders for fixtures

enum Fixture {
    static func source(_ id: String, name: String? = nil, summary: String = "") -> NewsSource {
        NewsSource(identifier: id, name: name ?? id, summary: summary,
                   url: "", category: "general", language: "en", country: "us")
    }

    static func article(_ title: String) -> Article {
        Article(title: title, summary: nil, url: "https://example.com/\(title)",
                imageURL: nil, sourceName: "BBC", author: nil, publishedAt: nil, content: nil)
    }
}
