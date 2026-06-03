//
//  ArticlesPresenter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Drives the articles list. Unlike sources, the `/everything` endpoint paginates
/// and searches server-side, so this presenter accumulates pages and tracks how
/// many results remain.
final class ArticlesPresenter: ArticlesPresenterProtocol {

    private weak var view: ArticlesViewProtocol?
    private let interactor: ArticlesInteractorProtocol
    private let router: ArticlesRouterProtocol
    private let source: NewsSource

    private let pageSize = 20
    private var page = 1
    private var totalResults = 0
    private var articles: [Article] = []
    private var query = ""
    private var isLoadingPage = false
    private var canLoadMore = true
    private var inFlight: Cancellable?

    init(view: ArticlesViewProtocol,
         interactor: ArticlesInteractorProtocol,
         router: ArticlesRouterProtocol,
         source: NewsSource) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.source = source
    }

    func viewDidLoad() {
        loadFirstPage()
    }

    func didTapRetry() {
        loadFirstPage()
    }

    func didSearch(query: String) {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed != self.query else { return }
        self.query = trimmed
        loadFirstPage()
    }

    func didReachBottom() {
        guard canLoadMore, !isLoadingPage, articles.count < totalResults else { return }
        loadNextPage()
    }

    func didSelectArticle(at index: Int) {
        guard articles.indices.contains(index) else { return }
        router.routeToDetail(article: articles[index])
    }

    private func loadFirstPage() {
        inFlight?.cancel()
        page = 1
        canLoadMore = true
        isLoadingPage = true
        view?.showState(.loading)

        inFlight = interactor.fetchArticles(request: makeRequest()) { [weak self] result in
            guard let self = self else { return }
            self.isLoadingPage = false
            switch result {
            case .success(let resultPage):
                self.totalResults = resultPage.totalResults
                self.articles = resultPage.articles
                self.renderFirstPage()
            case .failure(let error):
                self.view?.showState(.failure(error))
            }
        }
    }

    private func loadNextPage() {
        isLoadingPage = true
        page += 1
        view?.setLoadingMore(true)

        inFlight = interactor.fetchArticles(request: makeRequest()) { [weak self] result in
            guard let self = self else { return }
            self.isLoadingPage = false
            self.view?.setLoadingMore(false)
            switch result {
            case .success(let resultPage):
                self.totalResults = resultPage.totalResults
                self.articles.append(contentsOf: resultPage.articles)
                self.view?.display(self.articles, hasMore: self.hasMore)
            case .failure(let error):
                // The free plan caps results; treat "limit reached" as simply no more.
                self.page -= 1
                if case .api(let code, _) = error, code == "maximumResultsReached" {
                    self.canLoadMore = false
                }
                self.view?.display(self.articles, hasMore: self.hasMore)
            }
        }
    }

    private func renderFirstPage() {
        guard !articles.isEmpty else {
            view?.showState(emptyState())
            return
        }
        view?.showState(.content)
        view?.display(articles, hasMore: hasMore)
    }

    private var hasMore: Bool {
        canLoadMore && articles.count < totalResults
    }

    private func makeRequest() -> ArticlesRequest {
        ArticlesRequest(sourceId: source.identifier,
                        query: query.isEmpty ? nil : query,
                        page: page,
                        pageSize: pageSize)
    }

    private func emptyState() -> ListState {
        if query.isEmpty {
            return .empty(icon: "doc.text.magnifyingglass",
                          title: "No articles",
                          message: "\(source.name) has no articles to show right now.")
        }
        return .empty(icon: "magnifyingglass",
                      title: "No matches",
                      message: "No articles match \"\(query)\".")
    }
}
