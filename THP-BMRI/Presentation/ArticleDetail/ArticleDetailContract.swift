import Foundation

// VIPER contract for the article detail (web view) module.

protocol ArticleDetailViewProtocol: AnyObject {
    func load(_ url: URL)
    func showLoading(_ isLoading: Bool)
    func showInvalidURL()
}

protocol ArticleDetailPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didStartLoading()
    func didFinishLoading()
    func didFailLoading()
    func didTapShare()
}

protocol ArticleDetailInteractorProtocol: AnyObject {
    func resolveURL() -> URL?
}

protocol ArticleDetailRouterProtocol: AnyObject {
    func presentShare(url: URL)
}
