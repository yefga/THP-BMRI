//
//  ArticleDetailBuilder.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Assembles the article detail module.
enum ArticleDetailBuilder {
    static func build(article: Article) -> UIViewController {
        let view = ArticleDetailScreen()
        view.title = article.sourceName ?? "Article"
        let interactor = ArticleDetailInteractor(article: article)
        let router = ArticleDetailRouter()
        let presenter = ArticleDetailPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        router.viewController = view
        return view
    }
}
