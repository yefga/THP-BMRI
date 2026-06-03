//
//  UseCases.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Use cases are the verbs of the app. Interactors depend on these protocols so
/// the business intent is explicit and each screen is trivial to test with a fake.

protocol GetCategoriesUseCase {
    func execute() -> [Category]
}

protocol FetchSourcesUseCase {
    @discardableResult
    func execute(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    ) -> Cancellable
}

protocol FetchArticlesUseCase {
    @discardableResult
    func execute(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable
}

// MARK: - Default implementations

struct DefaultGetCategoriesUseCase: GetCategoriesUseCase {
    func execute() -> [Category] { Category.all }
}

struct DefaultFetchSourcesUseCase: FetchSourcesUseCase {
    private let repository: SourcesRepository
    init(repository: SourcesRepository) { self.repository = repository }

    @discardableResult
    func execute(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    ) -> Cancellable {
        repository.fetchSources(category: category, completion: completion)
    }
}

struct DefaultFetchArticlesUseCase: FetchArticlesUseCase {
    private let repository: ArticlesRepository
    init(repository: ArticlesRepository) { self.repository = repository }

    @discardableResult
    func execute(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable {
        repository.fetchArticles(request: request, completion: completion)
    }
}
