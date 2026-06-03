//
//  ArticleDetailInteractor.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Resolves the article's link into a usable URL.
final class ArticleDetailInteractor: ArticleDetailInteractorProtocol {

    private let article: Article

    init(article: Article) {
        self.article = article
    }

    func resolveURL() -> URL? {
        URL(string: article.url)
    }
}
