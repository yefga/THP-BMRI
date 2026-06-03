//
//  OnboardingPresenter.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Feeds the walkthrough pages to the view and, on "Get Started", records
/// completion and hands off to the router.
final class OnboardingPresenter: OnboardingPresenterProtocol {

    private weak var view: OnboardingViewProtocol?
    private let interactor: OnboardingInteractorProtocol
    private let router: OnboardingRouterProtocol

    private let pages: [OnboardingPage] = [
        OnboardingPage(icon: "newspaper",
                       title: "Stay Informed",
                       message: "Browse the latest headlines across business, tech, sports and more."),
        OnboardingPage(icon: "square.stack.3d.up",
                       title: "Pick Your Sources",
                       message: "Drill from a category into the outlets you trust."),
        OnboardingPage(icon: "magnifyingglass",
                       title: "Find What Matters",
                       message: "Search sources and articles, and read the full story right here.")
    ]

    init(view: OnboardingViewProtocol,
         interactor: OnboardingInteractorProtocol,
         router: OnboardingRouterProtocol) {
        self.view = view
        self.interactor = interactor
        self.router = router
    }

    func viewDidLoad() {
        view?.showPages(pages)
    }

    func didTapGetStarted() {
        interactor.completeOnboarding()
        router.finish()
    }
}
