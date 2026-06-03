//
//  ArticleDetailPresenter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Coordinates the web view: kicks off the load, toggles the progress bar, and
/// routes the share action.
final class ArticleDetailPresenter: ArticleDetailPresenterProtocol {

    private weak var view: ArticleDetailViewProtocol?
    private let interactor: ArticleDetailInteractorProtocol
    private let router: ArticleDetailRouterProtocol

    init(view: ArticleDetailViewProtocol,
         interactor: ArticleDetailInteractorProtocol,
         router: ArticleDetailRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() {
        guard let url = interactor.resolveURL() else {
            view?.showInvalidURL()
            return
        }
        view?.load(url)
    }

    func didStartLoading() {
        view?.showLoading(true)
    }

    func didFinishLoading() {
        view?.showLoading(false)
    }

    func didFailLoading() {
        view?.showLoading(false)
    }

    func didTapShare() {
        guard let url = interactor.resolveURL() else { return }
        router.presentShare(url: url)
    }
}
