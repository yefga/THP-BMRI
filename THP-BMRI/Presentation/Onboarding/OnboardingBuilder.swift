//
//  OnboardingBuilder.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Assembles the onboarding module and wires View ⇄ Presenter ⇄ Interactor ⇄ Router.
enum OnboardingBuilder {
    static func build(store: OnboardingStore, onFinish: @escaping () -> Void) -> UIViewController {
        let view = OnboardingScreen()
        let interactor = OnboardingInteractor(store: store)
        let router = OnboardingRouter(onFinish: onFinish)
        let presenter = OnboardingPresenter(view: view, interactor: interactor, router: router)
        view.presenter = presenter
        return view
    }
}
