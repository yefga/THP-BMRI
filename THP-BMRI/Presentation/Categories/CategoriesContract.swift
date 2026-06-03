import Foundation

// VIPER contract for the categories module.

protocol CategoriesViewProtocol: AnyObject {
    func showCategories(_ categories: [Category])
}

protocol CategoriesPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didSelectCategory(at index: Int)
}

protocol CategoriesInteractorProtocol: AnyObject {
    func loadCategories() -> [Category]
}

protocol CategoriesRouterProtocol: AnyObject {
    func routeToSources(category: Category)
}
