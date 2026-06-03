//
//  OnboardingInteractor.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Onboarding has one piece of business logic: remember that it's done.
final class OnboardingInteractor: OnboardingInteractorProtocol {

    private let store: OnboardingStore

    init(store: OnboardingStore) {
        self.store = store
    }

    func completeOnboarding() {
        store.markCompleted()
    }
}
