//
//  NewsDTOs.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Wire models that mirror NewsAPI's JSON exactly. They never leave the data
/// layer — mappers turn them into domain entities. Most fields are optional
/// because the API is generous with nulls.

struct SourcesResponseDTO: Decodable {
    let status: String
    let sources: [SourceDTO]
}

struct SourceDTO: Decodable {
    var id: String?
    var name: String?
    var description: String?
    var url: String?
    var category: String?
    var language: String?
    var country: String?
}

struct ArticlesResponseDTO: Decodable {
    let status: String
    let totalResults: Int
    let articles: [ArticleDTO]
}

struct ArticleDTO: Decodable {
    var source: ArticleSourceDTO?
    var author: String?
    var title: String?
    var description: String?
    var url: String?
    var urlToImage: String?
    var publishedAt: String?
    var content: String?
}

struct ArticleSourceDTO: Decodable {
    var id: String?
    var name: String?
}
