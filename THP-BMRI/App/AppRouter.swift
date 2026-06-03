import UIKit

/// Owns the very first navigation decision: show onboarding on first launch,
/// otherwise drop the user straight into the news flow. Concrete screens are
/// assembled by their VIPER builders through the shared `AppContainer`.
final class AppRouter {

    private let container = AppContainer()
    private let onboardingStore = OnboardingStore()
    private weak var window: UIWindow?

    func bootstrap(in window: UIWindow) {
        self.window = window
        window.rootViewController = makeRootViewController()
        window.makeKeyAndVisible()
    }

    private func makeRootViewController() -> UIViewController {
        if onboardingStore.hasCompletedOnboarding {
            return makeMainFlow()
        }
        return OnboardingBuilder.build(store: onboardingStore) { [weak self] in
            self?.showMainFlow()
        }
    }

    private func makeMainFlow() -> UIViewController {
        let navigation = UINavigationController(rootViewController: CategoriesBuilder.build(container: container))
        navigation.navigationBar.prefersLargeTitles = true
        return navigation
    }

    private func showMainFlow() {
        guard let window = window else { return }
        let main = makeMainFlow()
        UIView.transition(with: window, duration: 0.35, options: .transitionCrossDissolve) {
            window.rootViewController = main
        }
    }
}
