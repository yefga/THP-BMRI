//
//  SourcesBuilder.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Assembles the sources module for a given category.
enum SourcesBuilder {
    static func build(container: AppContainer, category: Category) -> UIViewController {
        let view = SourcesScreen()
        view.title = category.title
        let interactor = SourcesInteractor(fetchSourcesUseCase: container.makeFetchSourcesUseCase())
        let router = SourcesRouter(container: container)
        let presenter = SourcesPresenter(view: view, interactor: interactor, router: router, category: category)
        view.presenter = presenter
        router.viewController = view
        return view
    }
}
