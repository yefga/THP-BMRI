//
//  Category.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// A NewsAPI news category. The set is fixed by the API, so we model it as a
/// static domain list rather than a network call.
struct Category: Equatable {
    let identifier: String
    let title: String
    let iconName: String

    static let all: [Category] = [
        Category(identifier: "business", title: "Business", iconName: "chart.line.uptrend.xyaxis"),
        Category(identifier: "entertainment", title: "Entertainment", iconName: "film"),
        Category(identifier: "general", title: "General", iconName: "newspaper"),
        Category(identifier: "health", title: "Health", iconName: "heart"),
        Category(identifier: "science", title: "Science", iconName: "atom"),
        Category(identifier: "sports", title: "Sports", iconName: "sportscourt"),
        Category(identifier: "technology", title: "Technology", iconName: "cpu")
    ]
}
