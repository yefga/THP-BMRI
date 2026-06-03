//
//  NewsSource.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// A news outlet (e.g. BBC News). Returned by the sources endpoint and used to
/// scope the article list.
struct NewsSource: Equatable {
    let identifier: String
    let name: String
    let summary: String
    let url: String
    let category: String
    let language: String
    let country: String
}
