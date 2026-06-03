//
//  RealmObjects.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
import RealmSwift

/// Realm-backed rows. These never escape the cache layer; they're mapped to/from
/// domain entities at the boundary so Realm's thread-confined objects don't leak.

final class CachedSource: Object {
    @Persisted(primaryKey: true) var identifier: String
    @Persisted var name: String
    @Persisted var summary: String
    @Persisted var url: String
    @Persisted var category: String
    @Persisted var language: String
    @Persisted var country: String

    convenience init(source: NewsSource) {
        self.init()
        identifier = source.identifier
        name = source.name
        summary = source.summary
        url = source.url
        category = source.category
        language = source.language
        country = source.country
    }

    func toDomain() -> NewsSource {
        NewsSource(
            identifier: identifier,
            name: name,
            summary: summary,
            url: url,
            category: category,
            language: language,
            country: country
        )
    }
}

final class CachedArticle: Object {
    @Persisted(primaryKey: true) var url: String
    @Persisted(indexed: true) var sourceId: String
    @Persisted var orderIndex: Int
    @Persisted var title: String
    @Persisted var summary: String?
    @Persisted var imageURL: String?
    @Persisted var sourceName: String?
    @Persisted var author: String?
    @Persisted var publishedAt: Date?
    @Persisted var content: String?

    convenience init(article: Article, sourceId: String, orderIndex: Int) {
        self.init()
        url = article.url
        self.sourceId = sourceId
        self.orderIndex = orderIndex
        title = article.title
        summary = article.summary
        imageURL = article.imageURL
        sourceName = article.sourceName
        author = article.author
        publishedAt = article.publishedAt
        content = article.content
    }

    func toDomain() -> Article {
        Article(
            title: title,
            summary: summary,
            url: url,
            imageURL: imageURL,
            sourceName: sourceName,
            author: author,
            publishedAt: publishedAt,
            content: content
        )
    }
}
