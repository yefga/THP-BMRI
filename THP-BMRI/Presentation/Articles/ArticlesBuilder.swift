//
//  ArticlesBuilder.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Assembles the articles module for a given source.
enum ArticlesBuilder {
    static func build(container: AppContainer, source: NewsSource) -> UIViewController {
        let view = ArticlesScreen()
        view.title = source.name
        let interactor = ArticlesInteractor(fetchArticlesUseCase: container.makeFetchArticlesUseCase())
        let router = ArticlesRouter()
        let presenter = ArticlesPresenter(view: view, interactor: interactor, router: router, source: source)
        view.presenter = presenter
        router.viewController = view
        return view
    }
}
