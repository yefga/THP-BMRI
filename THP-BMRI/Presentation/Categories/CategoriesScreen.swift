//
//  CategoriesScreen.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// The home screen: a simple list of news categories. Tapping one drills into
/// its sources.
final class CategoriesScreen: UIViewController, CategoriesViewProtocol {

    var presenter: CategoriesPresenterProtocol?

    private let tableView = UITableView(frame: .zero, style: .insetGrouped)
    private var categories: [Category] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Categories"
        view.backgroundColor = Theme.Color.background
        setupTableView()
        presenter?.viewDidLoad()
    }

    func showCategories(_ categories: [Category]) {
        self.categories = categories
        tableView.reloadData()
    }

    private func setupTableView() {
        tableView.register(CategoryCellView.self)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 68
        view.addSubview(tableView)
        tableView.snp.makeConstraints { $0.edges.equalToSuperview() }
    }
}

extension CategoriesScreen: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        categories.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeue(CategoryCellView.self, for: indexPath)
        cell.configure(with: categories[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        presenter?.didSelectCategory(at: indexPath.row)
    }
}
