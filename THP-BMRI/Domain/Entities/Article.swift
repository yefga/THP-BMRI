//
//  Article.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// A single news article. `url` opens in the detail web view.
struct Article: Equatable {
    let title: String
    let summary: String?
    let url: String
    let imageURL: String?
    let sourceName: String?
    let author: String?
    let publishedAt: Date?
    let content: String?
}

/// One page of articles plus the total count, so pagination knows when to stop.
struct ArticlePage: Equatable {
    let articles: [Article]
    let totalResults: Int
}
