//
//  CategoriesContract.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

// VIPER contract for the categories module.

protocol CategoriesViewProtocol: AnyObject {
    func showCategories(_ categories: [Category])
}

protocol CategoriesPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didSelectCategory(at index: Int)
}

protocol CategoriesInteractorProtocol: AnyObject {
    func loadCategories() -> [Category]
}

protocol CategoriesRouterProtocol: AnyObject {
    func routeToSources(category: Category)
}
