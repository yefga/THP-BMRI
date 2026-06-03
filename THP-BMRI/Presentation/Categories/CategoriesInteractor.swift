//
//  CategoriesInteractor.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Supplies the (static) category list via the use case.
final class CategoriesInteractor: CategoriesInteractorProtocol {

    private let getCategories: GetCategoriesUseCase

    init(getCategories: GetCategoriesUseCase) {
        self.getCategories = getCategories
    }

    func loadCategories() -> [Category] {
        getCategories.execute()
    }
}
