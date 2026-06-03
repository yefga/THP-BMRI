//
//  AlamofireClient.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
import Alamofire

/// The one place Alamofire lives. It turns an `Endpoint` into a request, attaches
/// the API key, enforces the timeout, and translates every Alamofire/URL error
/// into our own `NetworkError` so nothing above this layer imports Alamofire.
final class AlamofireClient: HTTPClient {

    private let config: APIConfig
    private let session: Session
    private let decoder: JSONDecoder

    init(config: APIConfig = .shared) {
        self.config = config

        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = 15
        configuration.timeoutIntervalForResource = 20
        configuration.waitsForConnectivity = false
        self.session = Session(configuration: configuration)

        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .useDefaultKeys
        self.decoder = decoder
    }

    @discardableResult
    func request<T: Decodable>(
        _ endpoint: Endpoint,
        decode: T.Type,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) -> Cancellable {
        guard let url = endpoint.url(relativeTo: config.baseURL) else {
            completion(.failure(.invalidResponse))
            return EmptyCancellable()
        }

        var headers = endpoint.headers
        headers["X-Api-Key"] = config.apiKey

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = endpoint.method.rawValue
        urlRequest.timeoutInterval = endpoint.timeout
        headers.forEach { urlRequest.setValue($0.value, forHTTPHeaderField: $0.key) }

        Log.network.debug("→ \(endpoint.method.rawValue) \(url.path)")

        let request = session.request(urlRequest)
            .validate(statusCode: 200..<300)
            .responseData { [weak self] response in
                guard let self = self else { return }
                switch response.result {
                case .success(let data):
                    self.decode(data, completion: completion)
                case .failure(let afError):
                    if afError.isExplicitlyCancelledError { return }
                    let mapped = self.map(afError, statusCode: response.response?.statusCode, data: response.data)
                    Log.network.error("✗ \(url.path) — \(String(describing: mapped))")
                    completion(.failure(mapped))
                }
            }

        return RequestCancellable(request: request)
    }

    private func decode<T: Decodable>(
        _ data: Data,
        completion: @escaping (Result<T, NetworkError>) -> Void
    ) {
        do {
            let value = try decoder.decode(T.self, from: data)
            completion(.success(value))
        } catch {
            Log.network.error("Decoding failed: \(error.localizedDescription)")
            completion(.failure(.decoding))
        }
    }

    private func map(_ error: AFError, statusCode: Int?, data: Data?) -> NetworkError {
        if let apiError = decodeAPIError(data) {
            return apiError
        }

        if let urlError = error.underlyingError as? URLError {
            switch urlError.code {
            case .timedOut:
                return .timeout
            case .notConnectedToInternet, .networkConnectionLost, .dataNotAllowed, .cannotConnectToHost:
                return .noConnection
            default:
                break
            }
        }

        switch statusCode {
        case 401, 403: return .unauthorized
        case 429: return .rateLimited
        case .some(let code) where code >= 500: return .server(status: code)
        default: return .unknown
        }
    }

    private func decodeAPIError(_ data: Data?) -> NetworkError? {
        guard let data = data,
              let body = try? decoder.decode(NewsAPIErrorBody.self, from: data),
              body.status == "error" else { return nil }

        switch body.code {
        case "apiKeyInvalid", "apiKeyMissing", "apiKeyDisabled", "apiKeyExhausted":
            return .unauthorized
        case "rateLimited":
            return .rateLimited
        default:
            return .api(code: body.code, message: body.message)
        }
    }
}

/// NewsAPI's error envelope, e.g. `{ "status": "error", "code": "...", "message": "..." }`.
private struct NewsAPIErrorBody: Decodable {
    let status: String
    let code: String
    let message: String
}

private struct RequestCancellable: Cancellable {
    let request: Request
    func cancel() { request.cancel() }
}

private struct EmptyCancellable: Cancellable {
    func cancel() {}
}
