import Foundation

/// Onboarding's only route is "I'm done" — handled by a closure the app router
/// supplies so onboarding doesn't need to know how the main flow is built.
final class OnboardingRouter: OnboardingRouterProtocol {

    private let onFinish: () -> Void

    init(onFinish: @escaping () -> Void) {
        self.onFinish = onFinish
    }

    func finish() {
        onFinish()
    }
}
