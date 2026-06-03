//
//  CategoriesPresenterSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

private final class FakeCategoriesView: CategoriesViewProtocol {
    private(set) var shown: [THP_BMRI.Category] = []
    func showCategories(_ categories: [THP_BMRI.Category]) { shown = categories }
}

private final class FakeCategoriesInteractor: CategoriesInteractorProtocol {
    func loadCategories() -> [THP_BMRI.Category] { THP_BMRI.Category.all }
}

private final class FakeCategoriesRouter: CategoriesRouterProtocol {
    private(set) var routed: THP_BMRI.Category?
    func routeToSources(category: THP_BMRI.Category) { routed = category }
}

final class CategoriesPresenterSpec: QuickSpec {
    override class func spec() {
        var view: FakeCategoriesView!
        var router: FakeCategoriesRouter!
        var presenter: CategoriesPresenter!

        beforeEach {
            view = FakeCategoriesView()
            router = FakeCategoriesRouter()
            presenter = CategoriesPresenter(view: view,
                                            interactor: FakeCategoriesInteractor(),
                                            router: router)
        }

        it("shows all categories on load") {
            presenter.viewDidLoad()
            expect(view.shown) == THP_BMRI.Category.all
            expect(view.shown).to(haveCount(7))
        }

        it("routes to the tapped category's sources") {
            presenter.viewDidLoad()
            presenter.didSelectCategory(at: 2)
            expect(router.routed) == THP_BMRI.Category.all[2]
        }

        it("ignores an out-of-range selection") {
            presenter.viewDidLoad()
            presenter.didSelectCategory(at: 99)
            expect(router.routed).to(beNil())
        }
    }
}
