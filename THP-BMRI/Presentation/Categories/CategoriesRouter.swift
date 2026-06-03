//
//  CategoriesRouter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Pushes the sources screen for a chosen category.
final class CategoriesRouter: CategoriesRouterProtocol {

    weak var viewController: UIViewController?
    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
    }

    func routeToSources(category: Category) {
        let sources = SourcesBuilder.build(container: container, category: category)
        viewController?.navigationController?.pushViewController(sources, animated: true)
    }
}
