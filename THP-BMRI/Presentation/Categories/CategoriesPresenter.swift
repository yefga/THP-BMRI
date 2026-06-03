//
//  CategoriesPresenter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Loads the categories and translates a tapped row into a route to its sources.
final class CategoriesPresenter: CategoriesPresenterProtocol {

    private weak var view: CategoriesViewProtocol?
    private let interactor: CategoriesInteractorProtocol
    private let router: CategoriesRouterProtocol

    private var categories: [Category] = []

    init(view: CategoriesViewProtocol,
         interactor: CategoriesInteractorProtocol,
         router: CategoriesRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() {
        categories = interactor.loadCategories()
        view?.showCategories(categories)
    }

    func didSelectCategory(at index: Int) {
        guard categories.indices.contains(index) else { return }
        router.routeToSources(category: categories[index])
    }
}
