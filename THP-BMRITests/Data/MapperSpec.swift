//
//  MapperSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class MapperSpec: QuickSpec {
    override class func spec() {
        describe("SourceMapper") {
            it("maps valid sources and drops ones missing id or name") {
                let dtos = [
                    SourceDTO(id: "bbc-news", name: "BBC News", description: "desc",
                              url: "https://bbc.co.uk", category: "general", language: "en", country: "gb"),
                    SourceDTO(id: nil, name: "No ID", description: nil,
                              url: nil, category: nil, language: nil, country: nil),
                    SourceDTO(id: "x", name: nil, description: nil,
                              url: nil, category: nil, language: nil, country: nil)
                ]
                let sources = SourceMapper.map(dtos)
                expect(sources).to(haveCount(1))
                expect(sources.first?.identifier) == "bbc-news"
                expect(sources.first?.summary) == "desc"
            }
        }

        describe("ArticleMapper") {
            it("drops removed articles and ones without a url") {
                let dtos = [
                    ArticleDTO(source: ArticleSourceDTO(id: "bbc", name: "BBC"), author: "A",
                               title: "Real story", description: "d", url: "https://x.com/1",
                               urlToImage: nil, publishedAt: "2024-01-02T03:04:05Z", content: nil),
                    ArticleDTO(source: nil, author: nil, title: "[Removed]", description: nil,
                               url: "https://x.com/2", urlToImage: nil, publishedAt: nil, content: nil),
                    ArticleDTO(source: nil, author: nil, title: "No URL", description: nil,
                               url: nil, urlToImage: nil, publishedAt: nil, content: nil)
                ]
                let articles = ArticleMapper.map(dtos)
                expect(articles).to(haveCount(1))
                expect(articles.first?.title) == "Real story"
            }

            it("parses ISO-8601 publishedAt dates") {
                let dto = ArticleDTO(source: nil, author: nil, title: "T", description: nil,
                                     url: "https://x.com", urlToImage: nil,
                                     publishedAt: "2024-01-02T03:04:05Z", content: nil)
                let article = ArticleMapper.map([dto]).first
                expect(article?.publishedAt).toNot(beNil())
            }
        }
    }
}
