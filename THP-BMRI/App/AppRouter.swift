import UIKit

/// Owns the very first navigation decision: show onboarding on first launch,
/// otherwise drop the user straight into the news flow. The concrete screens
/// are assembled by their VIPER builders through the shared `AppContainer`.
final class AppRouter {

    private let container = AppContainer()

    func bootstrap(in window: UIWindow) {
        window.rootViewController = makeRootViewController()
        window.makeKeyAndVisible()
    }

    private func makeRootViewController() -> UIViewController {
        // Placeholder until the VIPER screens land. Replaced in the screens phase.
        let placeholder = UIViewController()
        placeholder.view.backgroundColor = .systemBackground
        return placeholder
    }
}
