//
//  HTTPClient.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// The seam every repository talks to. Screens and use cases depend on this
/// protocol, never on Alamofire, which keeps the data layer testable with a
/// simple in-memory fake.
protocol HTTPClient {
    @discardableResult
    func request<T: Decodable>(
        _ endpoint: Endpoint,
        decode: T.Type,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) -> Cancellable
}

/// Minimal handle so callers can cancel an in-flight request (e.g. when a search
/// query changes). Mirrors Alamofire's `Request` without leaking it.
protocol Cancellable {
    func cancel()
}
