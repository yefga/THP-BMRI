//
//  SourcesScreen.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// Lists the sources for a category, with a search bar and endless scrolling.
final class SourcesScreen: UIViewController, SourcesViewProtocol {

    var presenter: SourcesPresenterProtocol?

    private let stateContainer = StateContainerView()
    private let tableView = UITableView(frame: .zero, style: .plain)
    private let searchController = UISearchController(searchResultsController: nil)
    private var sources: [NewsSource] = []
    private var hasMore = false

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Theme.Color.background
        setupViews()
        presenter?.viewDidLoad()
    }

    func display(_ sources: [NewsSource], hasMore: Bool) {
        self.sources = sources
        self.hasMore = hasMore
        tableView.reloadData()
    }

    func showState(_ state: ListState) {
        stateContainer.apply(state)
    }

    private func setupViews() {
        stateContainer.onRetry = { [weak self] in self?.presenter?.didTapRetry() }
        view.addSubview(stateContainer)
        stateContainer.snp.makeConstraints { $0.edges.equalToSuperview() }

        tableView.register(SourceCellView.self)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 92
        tableView.keyboardDismissMode = .onDrag
        stateContainer.contentView.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalToSuperview() }

        searchController.searchResultsUpdater = self
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchBar.placeholder = "Search sources"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }
}

extension SourcesScreen: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        sources.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeue(SourceCellView.self, for: indexPath)
        cell.configure(with: sources[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter?.didSelectSource(at: indexPath.row)
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard hasMore else { return }
        let offsetY = scrollView.contentOffset.y
        let threshold = scrollView.contentSize.height - scrollView.frame.height - 200
        if offsetY > threshold {
            presenter?.didReachBottom()
        }
    }
}

extension SourcesScreen: UISearchResultsUpdating {
    func updateSearchResults(for searchController: UISearchController) {
        presenter?.didSearch(query: searchController.searchBar.text ?? "")
    }
}
