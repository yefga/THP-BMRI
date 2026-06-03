import Foundation

/// Supplies the (static) category list via the use case.
final class CategoriesInteractor: CategoriesInteractorProtocol {

    private let getCategories: GetCategoriesUseCase

    init(getCategories: GetCategoriesUseCase) {
        self.getCategories = getCategories
    }

    func loadCategories() -> [Category] {
        getCategories.execute()
    }
}
