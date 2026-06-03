import UIKit

/// Pushes the sources screen for a chosen category.
final class CategoriesRouter: CategoriesRouterProtocol {

    weak var viewController: UIViewController?
    private let container: AppContainer

    init(container: AppContainer) {
        self.container = container
    }

    func routeToSources(category: Category) {
        let sources = SourcesBuilder.build(container: container, category: category)
        viewController?.navigationController?.pushViewController(sources, animated: true)
    }
}
