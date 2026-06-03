import Foundation

/// Fetches a page of articles via the use case.
final class ArticlesInteractor: ArticlesInteractorProtocol {

    private let fetchArticlesUseCase: FetchArticlesUseCase

    init(fetchArticlesUseCase: FetchArticlesUseCase) {
        self.fetchArticlesUseCase = fetchArticlesUseCase
    }

    @discardableResult
    func fetchArticles(
        request: ArticlesRequest,
        completion: @escaping (Result<ArticlePage, NetworkError>) -> Void
    ) -> Cancellable {
        fetchArticlesUseCase.execute(request: request, completion: completion)
    }
}
