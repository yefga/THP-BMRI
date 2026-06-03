//
//  NewsMappers.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// DTO → entity translation. This is also where we drop junk the API sometimes
/// returns (sources without an id, removed articles with no title/url) so the UI
/// only ever sees usable items.

enum SourceMapper {
    static func map(_ dtos: [SourceDTO]) -> [NewsSource] {
        dtos.compactMap { dto in
            guard let identifier = dto.id, !identifier.isEmpty,
                  let name = dto.name, !name.isEmpty else { return nil }
            return NewsSource(
                identifier: identifier,
                name: name,
                summary: dto.description ?? "",
                url: dto.url ?? "",
                category: dto.category ?? "",
                language: dto.language ?? "",
                country: dto.country ?? ""
            )
        }
    }
}

enum ArticleMapper {
    private static let isoFormatter: ISO8601DateFormatter = {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime]
        return formatter
    }()

    static func map(_ dtos: [ArticleDTO]) -> [Article] {
        dtos.compactMap { dto in
            guard let title = dto.title, title != "[Removed]", !title.isEmpty,
                  let url = dto.url, !url.isEmpty else { return nil }
            return Article(
                title: title,
                summary: dto.description,
                url: url,
                imageURL: dto.urlToImage,
                sourceName: dto.source?.name,
                author: dto.author,
                publishedAt: dto.publishedAt.flatMap(isoFormatter.date(from:)),
                content: dto.content
            )
        }
    }
}
