import UIKit

/// Pushes the article detail web view.
final class ArticlesRouter: ArticlesRouterProtocol {

    weak var viewController: UIViewController?

    func routeToDetail(article: Article) {
        let detail = ArticleDetailBuilder.build(article: article)
        viewController?.navigationController?.pushViewController(detail, animated: true)
    }
}
