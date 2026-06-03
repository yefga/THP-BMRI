//
//  ArticlesPresenterSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class ArticlesPresenterSpec: QuickSpec {
    override class func spec() {
        var view: FakeArticlesView!
        var interactor: FakeArticlesInteractor!
        var router: FakeArticlesRouter!
        var presenter: ArticlesPresenter!

        let source = Fixture.source("bbc-news", name: "BBC News")

        beforeEach {
            view = FakeArticlesView()
            interactor = FakeArticlesInteractor()
            router = FakeArticlesRouter()
            presenter = ArticlesPresenter(view: view, interactor: interactor, router: router, source: source)
        }

        describe("first page") {
            it("shows loading then content and reports more remain") {
                interactor.handler = { _ in
                    .success(ArticlePage(articles: (1...20).map { Fixture.article("a\($0)") }, totalResults: 100))
                }
                presenter.viewDidLoad()

                expect(view.states) == ["loading", "content"]
                expect(view.displayed).to(haveCount(20))
                expect(view.hasMore) == true
            }

            it("shows empty when there are no articles") {
                interactor.handler = { _ in .success(ArticlePage(articles: [], totalResults: 0)) }
                presenter.viewDidLoad()
                expect(view.states) == ["loading", "empty"]
            }

            it("shows failure on error") {
                interactor.handler = { _ in .failure(.noConnection) }
                presenter.viewDidLoad()
                expect(view.states) == ["loading", "failure"]
                expect(view.lastError) == .noConnection
            }
        }

        describe("server-side pagination") {
            let total = 45
            beforeEach {
                interactor.handler = { request in
                    let start = (request.page - 1) * 20
                    let end = min(start + 20, total)
                    let articles = start < end ? ((start + 1)...end).map { Fixture.article("a\($0)") } : []
                    return .success(ArticlePage(articles: articles, totalResults: total))
                }
                presenter.viewDidLoad()
            }

            it("requests the next page and appends results") {
                presenter.didReachBottom()

                expect(interactor.requests.map { $0.page }) == [1, 2]
                expect(view.displayed).to(haveCount(40))
                expect(view.hasMore) == true
                expect(view.loadingMoreEvents) == [true, false]
            }

            it("stops paging once everything is loaded") {
                presenter.didReachBottom()   // page 2 -> 40
                presenter.didReachBottom()   // page 3 -> 45 (capped by total)
                expect(view.displayed.count) == 45
                expect(view.hasMore) == false
            }
        }

        describe("search") {
            it("reloads from page one with the query") {
                interactor.handler = { _ in
                    .success(ArticlePage(articles: [Fixture.article("hit")], totalResults: 1))
                }
                presenter.viewDidLoad()
                presenter.didSearch(query: "swift")

                expect(interactor.requests.last?.query) == "swift"
                expect(interactor.requests.last?.page) == 1
            }
        }

        describe("selection") {
            it("routes to the article detail") {
                interactor.handler = { _ in
                    .success(ArticlePage(articles: [Fixture.article("story")], totalResults: 1))
                }
                presenter.viewDidLoad()
                presenter.didSelectArticle(at: 0)
                expect(router.routedArticle?.title) == "story"
            }
        }
    }
}
