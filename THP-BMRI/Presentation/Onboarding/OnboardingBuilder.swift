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
