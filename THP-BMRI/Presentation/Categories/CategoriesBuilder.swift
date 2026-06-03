//
//  CategoriesBuilder.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Assembles the categories module.
enum CategoriesBuilder {
    static func build(container: AppContainer) -> UIViewController {
        let view = CategoriesScreen()
        let interactor = CategoriesInteractor(getCategories: container.makeGetCategoriesUseCase())
        let router = CategoriesRouter(container: container)
        let presenter = CategoriesPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        router.viewController = view
        return view
    }
}
