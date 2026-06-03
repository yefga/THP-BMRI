import Foundation

/// HTTP verbs we actually use. NewsAPI is read-only, so today this is just GET,
/// but the type keeps the request layer honest and easy to extend.
enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
}
