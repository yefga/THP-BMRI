import Foundation

/// Wires up the in-simulator debugging helpers (netfox for network inspection,
/// FLEX for UI inspection). Everything here is compiled out of Release builds.
enum DebugTools {

    static func startIfNeeded() {
        #if DEBUG
        startNetfox()
        Log.app.debug("Debug tools started (netfox). Shake the device to toggle FLEX.")
        #endif
    }

    #if DEBUG
    private static func startNetfox() {
        #if canImport(netfox)
        import_netfox_start()
        #endif
    }
    #endif
}

#if DEBUG && canImport(netfox)
import netfox

private func import_netfox_start() {
    NFX.sharedInstance().start()
}
#endif
