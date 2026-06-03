//
//  SourcesRepositoryImpl.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Network-first sources repository with a Realm fallback: a successful fetch is
/// cached per category, and if we later lose connectivity we serve the cached
/// list instead of an error.
final class SourcesRepositoryImpl: SourcesRepository {

    private let client: HTTPClient
    private let cache: CacheService

    init(client: HTTPClient, cache: CacheService) {
        self.client = client
        self.cache = cache
    }

    @discardableResult
    func fetchSources(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    ) -> Cancellable {
        client.request(NewsEndpoint.sources(category: category), decode: SourcesResponseDTO.self) { [cache] result in
            switch result {
            case .success(let dto):
                let sources = SourceMapper.map(dto.sources)
                cache.saveSources(sources, category: category)
                completion(.success(sources))
            case .failure(let error):
                let cached = cache.loadSources(category: category)
                if error.isConnectivity, !cached.isEmpty {
                    Log.data.info("Serving \(cached.count) cached sources for \(category) (offline)")
                    completion(.success(cached))
                } else {
                    completion(.failure(error))
                }
            }
        }
    }
}
