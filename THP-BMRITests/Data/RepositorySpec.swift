//
//  RepositorySpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class RepositorySpec: QuickSpec {
    override class func spec() {
        describe("SourcesRepositoryImpl") {
            var client: StubHTTPClient!
            var cache: InMemoryCache!
            var repository: SourcesRepositoryImpl!

            beforeEach {
                client = StubHTTPClient()
                cache = InMemoryCache()
                repository = SourcesRepositoryImpl(client: client, cache: cache)
            }

            it("maps and caches sources on success") {
                client.result = .success(.json("""
                { "status": "ok", "sources": [
                    { "id": "bbc-news", "name": "BBC News", "description": "d",
                      "url": "https://bbc.co.uk", "category": "general",
                      "language": "en", "country": "gb" }
                ] }
                """))

                var received: [NewsSource]?
                repository.fetchSources(category: "general") { received = try? $0.get() }

                expect(received).to(haveCount(1))
                expect(cache.loadSources(category: "general")).to(haveCount(1))
            }

            it("falls back to cache when offline") {
                cache.saveSources(
                    [NewsSource(identifier: "cached", name: "Cached", summary: "",
                                url: "", category: "general", language: "en", country: "us")],
                    category: "general"
                )
                client.result = .failure(.noConnection)

                var received: [NewsSource]?
                repository.fetchSources(category: "general") { received = try? $0.get() }

                expect(received?.first?.identifier) == "cached"
            }

            it("surfaces the error when offline with no cache") {
                client.result = .failure(.timeout)

                var error: NetworkError?
                repository.fetchSources(category: "general") {
                    if case .failure(let failure) = $0 { error = failure }
                }

                expect(error) == .timeout
            }
        }

        describe("ArticlesRepositoryImpl") {
            it("returns a page with the total count and caches the first page") {
                let client = StubHTTPClient()
                let cache = InMemoryCache()
                let repository = ArticlesRepositoryImpl(client: client, cache: cache)
                client.result = .success(.json("""
                { "status": "ok", "totalResults": 42, "articles": [
                    { "title": "Story", "url": "https://x.com/1" }
                ] }
                """))

                var page: ArticlePage?
                repository.fetchArticles(request: ArticlesRequest(sourceId: "bbc-news")) {
                    page = try? $0.get()
                }

                expect(page?.totalResults) == 42
                expect(page?.articles).to(haveCount(1))
                expect(cache.loadArticles(sourceId: "bbc-news")).to(haveCount(1))
            }
        }
    }
}
