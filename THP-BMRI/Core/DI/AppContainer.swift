import Foundation

/// Composition root. Builds the long-lived collaborators (network client,
/// repositories, use cases) once and hands them to the VIPER builders. Keeping
/// construction here keeps the screens free of `init` wiring and makes them easy
/// to test with fakes.
final class AppContainer {
    // Populated in the core/data phases.
}
