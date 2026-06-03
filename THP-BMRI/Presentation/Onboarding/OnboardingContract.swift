import Foundation

/// A single onboarding page's content.
struct OnboardingPage: Equatable {
    let icon: String
    let title: String
    let message: String
}

// VIPER contract for the onboarding module.

protocol OnboardingViewProtocol: AnyObject {
    func showPages(_ pages: [OnboardingPage])
}

protocol OnboardingPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapGetStarted()
}

protocol OnboardingInteractorProtocol: AnyObject {
    func completeOnboarding()
}

protocol OnboardingRouterProtocol: AnyObject {
    func finish()
}
