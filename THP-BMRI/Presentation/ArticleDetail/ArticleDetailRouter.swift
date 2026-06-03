import UIKit

/// Presents the system share sheet for the article link.
final class ArticleDetailRouter: ArticleDetailRouterProtocol {

    weak var viewController: UIViewController?

    func presentShare(url: URL) {
        let activity = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        activity.popoverPresentationController?.barButtonItem = viewController?.navigationItem.rightBarButtonItem
        viewController?.present(activity, animated: true)
    }
}
