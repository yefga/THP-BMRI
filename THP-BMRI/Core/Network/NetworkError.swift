//
//  NetworkError.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Every failure the network layer can produce, normalised so the UI can react
/// without knowing anything about Alamofire or `URLError`. `userMessage` is the
/// copy we surface in the error view; `isTimeout` drives the dedicated
/// timeout design called for in the brief.
enum NetworkError: Error, Equatable {
    case timeout
    case noConnection
    case unauthorized
    case rateLimited
    case server(status: Int)
    case api(code: String, message: String)
    case decoding
    case invalidResponse
    case unknown

    var isTimeout: Bool { self == .timeout }

    var isConnectivity: Bool { self == .timeout || self == .noConnection }

    var userMessage: String {
        switch self {
        case .timeout:
            return "This is taking longer than expected. Check your connection and try again."
        case .noConnection:
            return "You appear to be offline. Reconnect and try again."
        case .unauthorized:
            return "We couldn't authenticate with the news service. Check the API key."
        case .rateLimited:
            return "You've hit the request limit for now. Please try again a little later."
        case .server:
            return "The news service is having trouble right now. Please try again."
        case .api(_, let message):
            return message
        case .decoding, .invalidResponse:
            return "We received an unexpected response. Please try again."
        case .unknown:
            return "Something went wrong. Please try again."
        }
    }

    var title: String {
        switch self {
        case .timeout: return "Request timed out"
        case .noConnection: return "No connection"
        default: return "Something went wrong"
        }
    }
}
