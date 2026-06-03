//
//  ArticlesContract.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

// VIPER contract for the articles module.

protocol ArticlesViewProtocol: AnyObject {
    func display(_ articles: [Article], hasMore: Bool)
    func showState(_ state: ListState)
    func setLoadingMore(_ isLoading: Bool)
}

protocol ArticlesPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func didSearch(query: String)
    func didReachBottom()
    func didSelectArticle(at index: Int)
}

protocol ArticlesInteractorProtocol: AnyObject {
    @discardableResult
    func fetchArticles(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable
}

protocol ArticlesRouterProtocol: AnyObject {
    func routeToDetail(article: Article)
}
