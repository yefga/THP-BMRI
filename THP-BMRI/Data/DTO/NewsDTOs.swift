import Foundation

/// Wire models that mirror NewsAPI's JSON exactly. They never leave the data
/// layer — mappers turn them into domain entities. Most fields are optional
/// because the API is generous with nulls.

struct SourcesResponseDTO: Decodable {
    let status: String
    let sources: [SourceDTO]
}

struct SourceDTO: Decodable {
    let id: String?
    let name: String?
    let description: String?
    let url: String?
    let category: String?
    let language: String?
    let country: String?
}

struct ArticlesResponseDTO: Decodable {
    let status: String
    let totalResults: Int
    let articles: [ArticleDTO]
}

struct ArticleDTO: Decodable {
    let source: ArticleSourceDTO?
    let author: String?
    let title: String?
    let description: String?
    let url: String?
    let urlToImage: String?
    let publishedAt: String?
    let content: String?
}

struct ArticleSourceDTO: Decodable {
    let id: String?
    let name: String?
}
