//
//  SourcesPresenterSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class SourcesPresenterSpec: QuickSpec {
    override class func spec() {
        var view: FakeSourcesView!
        var interactor: FakeSourcesInteractor!
        var router: FakeSourcesRouter!
        var presenter: SourcesPresenter!

        let category = THP_BMRI.Category(identifier: "general", title: "General", iconName: "newspaper")

        beforeEach {
            view = FakeSourcesView()
            interactor = FakeSourcesInteractor()
            router = FakeSourcesRouter()
            presenter = SourcesPresenter(view: view, interactor: interactor, router: router, category: category)
        }

        describe("loading") {
            it("shows loading then content with the first page") {
                interactor.result = .success((1...20).map { Fixture.source("s\($0)") })
                presenter.viewDidLoad()

                expect(view.states) == ["loading", "content"]
                expect(view.displayed).to(haveCount(15))   // pageSize
                expect(view.hasMore) == true
            }

            it("shows an empty state when the category has no sources") {
                interactor.result = .success([])
                presenter.viewDidLoad()

                expect(view.states) == ["loading", "empty"]
                expect(view.lastEmptyTitle) == "No sources"
            }

            it("shows the failure state and keeps the error") {
                interactor.result = .failure(.timeout)
                presenter.viewDidLoad()

                expect(view.states) == ["loading", "failure"]
                expect(view.lastError) == .timeout
            }
        }

        describe("search and paging") {
            beforeEach {
                interactor.result = .success([
                    Fixture.source("bbc", name: "BBC News"),
                    Fixture.source("cnn", name: "CNN"),
                    Fixture.source("ft", name: "Financial Times", summary: "Business news")
                ])
                presenter.viewDidLoad()
            }

            it("filters by name locally") {
                presenter.didSearch(query: "cnn")
                expect(view.displayed.map { $0.identifier }) == ["cnn"]
            }

            it("matches the summary too") {
                presenter.didSearch(query: "business")
                expect(view.displayed.map { $0.identifier }) == ["ft"]
            }

            it("shows the no-matches empty state") {
                presenter.didSearch(query: "zzz")
                expect(view.states.last) == "empty"
                expect(view.lastEmptyTitle) == "No matches"
            }

            it("routes to articles for the selected source") {
                presenter.didSelectSource(at: 0)
                expect(router.routedSource?.identifier) == "bbc"
            }
        }

        describe("client-side endless scrolling") {
            it("grows the displayed window on reaching the bottom") {
                interactor.result = .success((1...40).map { Fixture.source("s\($0)") })
                presenter.viewDidLoad()
                expect(view.displayed).to(haveCount(15))

                presenter.didReachBottom()
                expect(view.displayed).to(haveCount(30))

                presenter.didReachBottom()
                expect(view.displayed).to(haveCount(40))
                expect(view.hasMore) == false
            }
        }
    }
}
