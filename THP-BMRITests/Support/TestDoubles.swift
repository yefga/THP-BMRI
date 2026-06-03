//
//  TestDoubles.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
@testable import THP_BMRI

/// Stub HTTP client that returns canned JSON (so real decoding is exercised) or a
/// canned error, and records the endpoint it was handed.
final class StubHTTPClient: HTTPClient {

    var result: Result<Data, NetworkError> = .failure(.unknown)
    private(set) var lastEndpoint: Endpoint?
    private(set) var requestCount = 0

    @discardableResult
    func request<T: Decodable>(
        _ endpoint: Endpoint,
        decode: T.Type,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) -> Cancellable {
        lastEndpoint = endpoint
        requestCount += 1
        switch result {
        case .success(let data):
            do {
                completion(.success(try JSONDecoder().decode(T.self, from: data)))
            } catch {
                completion(.failure(.decoding))
            }
        case .failure(let error):
            completion(.failure(error))
        }
        return NoopCancellable()
    }
}

/// In-memory `CacheService` for asserting the network/cache fallback behaviour.
final class InMemoryCache: CacheService {

    private var sources: [String: [NewsSource]] = [:]
    private var articles: [String: [Article]] = [:]

    func saveSources(_ sources: [NewsSource], category: String) {
        self.sources[category] = sources
    }

    func loadSources(category: String) -> [NewsSource] {
        sources[category] ?? []
    }

    func saveArticles(_ articles: [Article], sourceId: String) {
        self.articles[sourceId] = articles
    }

    func loadArticles(sourceId: String) -> [Article] {
        articles[sourceId] ?? []
    }
}

struct NoopCancellable: Cancellable {
    func cancel() {}
}

extension Data {
    /// Convenience for inlining JSON fixtures in specs.
    static func json(_ string: String) -> Data { Data(string.utf8) }
}
