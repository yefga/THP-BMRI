//
//  SourcesPresenter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Drives the sources list. NewsAPI hands back every source for a category in one
/// response, so search is a local filter and "endless scrolling" is client-side
/// paging over the filtered array.
final class SourcesPresenter: SourcesPresenterProtocol {

    private weak var view: SourcesViewProtocol?
    private let interactor: SourcesInteractorProtocol
    private let router: SourcesRouterProtocol
    private let category: Category

    private let pageSize = 15
    private var allSources: [NewsSource] = []
    private var filtered: [NewsSource] = []
    private var displayed: [NewsSource] = []
    private var query = ""

    init(view: SourcesViewProtocol,
         interactor: SourcesInteractorProtocol,
         router: SourcesRouterProtocol,
         category: Category) {
        self.view = view
        self.interactor = interactor
        self.router = router
        self.category = category
    }

    func viewDidLoad() {
        loadSources()
    }

    func didTapRetry() {
        loadSources()
    }

    func didSearch(query: String) {
        self.query = query.trimmingCharacters(in: .whitespacesAndNewlines)
        applyFilterAndReset()
    }

    func didReachBottom() {
        guard displayed.count < filtered.count else { return }
        let nextCount = min(displayed.count + pageSize, filtered.count)
        displayed = Array(filtered.prefix(nextCount))
        view?.display(displayed, hasMore: displayed.count < filtered.count)
    }

    func didSelectSource(at index: Int) {
        guard displayed.indices.contains(index) else { return }
        router.routeToArticles(source: displayed[index])
    }

    private func loadSources() {
        view?.showState(.loading)
        interactor.fetchSources(category: category.identifier) { [weak self] result in
            guard let self = self else { return }
            switch result {
            case .success(let sources):
                self.allSources = sources
                self.applyFilterAndReset()
            case .failure(let error):
                self.view?.showState(.failure(error))
            }
        }
    }

    private func applyFilterAndReset() {
        filtered = query.isEmpty ? allSources : allSources.filter { source in
            source.name.localizedCaseInsensitiveContains(query) ||
            source.summary.localizedCaseInsensitiveContains(query)
        }

        guard !filtered.isEmpty else {
            view?.showState(emptyState())
            return
        }

        displayed = Array(filtered.prefix(pageSize))
        view?.showState(.content)
        view?.display(displayed, hasMore: displayed.count < filtered.count)
    }

    private func emptyState() -> ListState {
        if query.isEmpty {
            return .empty(icon: "tray",
                          title: "No sources",
                          message: "There are no sources in \(category.title) right now.")
        }
        return .empty(icon: "magnifyingglass",
                      title: "No matches",
                      message: "No sources match \"\(query)\".")
    }
}
