import Foundation

/// Remembers whether the user has finished onboarding so we only show it on the
/// first launch. Backed by `UserDefaults` — overkill to involve Realm for a flag.
struct OnboardingStore {

    private let defaults: UserDefaults
    private let key = "onboarding.completed"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    var hasCompletedOnboarding: Bool {
        defaults.bool(forKey: key)
    }

    func markCompleted() {
        defaults.set(true, forKey: key)
    }
}
