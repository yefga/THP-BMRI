//
//  SourcesRouter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Pushes the articles screen for a chosen source.
final class SourcesRouter: SourcesRouterProtocol {

    weak var viewController: UIViewController?
    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
    }

    func routeToArticles(source: NewsSource) {
        let articles = ArticlesBuilder.build(container: container, source: source)
        viewController?.navigationController?.pushViewController(articles, animated: true)
    }
}
