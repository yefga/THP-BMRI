//
//  CacheService.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Tiny persistence seam used by the repositories. Abstracted so Realm stays an
/// implementation detail and tests can swap in an in-memory double.
protocol CacheService {
    func saveSources(_ sources: [NewsSource], category: String)
    func loadSources(category: String) -> [NewsSource]
    func saveArticles(_ articles: [Article], sourceId: String)
    func loadArticles(sourceId: String) -> [Article]
}
