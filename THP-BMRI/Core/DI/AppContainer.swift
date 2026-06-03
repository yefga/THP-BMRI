//
//  AppContainer.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Composition root. Builds the long-lived collaborators (network client, cache,
/// repositories) once and vends use cases to the VIPER builders. Keeping
/// construction here keeps the screens free of `init` wiring and easy to test
/// with fakes.
final class AppContainer {

    let httpClient: HTTPClient
    let cache: CacheService
    private let sourcesRepository: SourcesRepository
    private let articlesRepository: ArticlesRepository

    init() {
        httpClient = AlamofireClient()
        cache = RealmCacheService()
        sourcesRepository = SourcesRepositoryImpl(client: httpClient, cache: cache)
        articlesRepository = ArticlesRepositoryImpl(client: httpClient, cache: cache)
    }

    func makeGetCategoriesUseCase() -> GetCategoriesUseCase {
        DefaultGetCategoriesUseCase()
    }

    func makeFetchSourcesUseCase() -> FetchSourcesUseCase {
        DefaultFetchSourcesUseCase(repository: sourcesRepository)
    }

    func makeFetchArticlesUseCase() -> FetchArticlesUseCase {
        DefaultFetchArticlesUseCase(repository: articlesRepository)
    }
}
