//
//  ArticlesScreen.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// Lists a source's articles with debounced server-side search and endless
/// scrolling (a spinner footer appears while the next page loads).
final class ArticlesScreen: UIViewController, ArticlesViewProtocol {

    var presenter: ArticlesPresenterProtocol?

    private let stateContainer = StateContainerView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let searchController = UISearchController(searchResultsController: nil)
    private let loadingFooter = LoadingFooterView()
    private var articles: [Article] = []
    private var hasMore = false
    private var searchWorkItem: DispatchWorkItem?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Theme.Color.background
        setupViews()
        presenter?.viewDidLoad()
    }

    func display(_ articles: [Article], hasMore: Bool) {
        self.articles = articles
        self.hasMore = hasMore
        tableView.reloadData()
    }

    func showState(_ state: ListState) {
        stateContainer.apply(state)
    }

    func setLoadingMore(_ isLoading: Bool) {
        if isLoading {
            loadingFooter.start()
            tableView.tableFooterView = loadingFooter
        } else {
            loadingFooter.stop()
            tableView.tableFooterView = nil
        }
    }

    private func setupViews() {
        stateContainer.onRetry = { [weak self] in self?.presenter?.didTapRetry() }
        view.addSubview(stateContainer)
        stateContainer.snp.makeConstraints { $0.edges.equalToSuperview() }

        tableView.register(ArticleCellView.self)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 96
        tableView.keyboardDismissMode = .onDrag
        stateContainer.contentView.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalToSuperview() }

        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search articles"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }
}

extension ArticlesScreen: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        articles.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeue(ArticleCellView.self, for: indexPath)
        cell.configure(with: articles[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter?.didSelectArticle(at: indexPath.row)
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard hasMore else { return }
        let offsetY = scrollView.contentOffset.y
        let threshold = scrollView.contentSize.height - scrollView.frame.height - 300
        if offsetY > threshold {
            presenter?.didReachBottom()
        }
    }
}

extension ArticlesScreen: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        // Debounce so we don't fire a request on every keystroke.
        searchWorkItem?.cancel()
        let query = searchController.searchBar.text ?? ""
        let workItem = DispatchWorkItem { [weak self] in
            self?.presenter?.didSearch(query: query)
        }
        searchWorkItem = workItem
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4, execute: workItem)
    }
}
