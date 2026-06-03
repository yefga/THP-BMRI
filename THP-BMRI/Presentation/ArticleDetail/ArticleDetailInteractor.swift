import Foundation

/// Resolves the article's link into a usable URL.
final class ArticleDetailInteractor: ArticleDetailInteractorProtocol {

    private let article: Article

    init(article: Article) {
        self.article = article
    }

    func resolveURL() -> URL? {
        URL(string: article.url)
    }
}
