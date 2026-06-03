//
//  DebugTools.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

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

    /// Toggles the FLEX UI inspector — wired to the shake gesture via `DebugWindow`.
    static func toggleInspector() {
        #if DEBUG && canImport(FLEX)
        import_flex_toggle()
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

#if DEBUG
/// In debug builds, shaking the device opens FLEX so we can poke at the live UI.
final class DebugWindow: UIWindow {
    override func motionBegan(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake { DebugTools.toggleInspector() }
        super.motionBegan(motion, with: event)
    }
}
#endif

#if DEBUG && canImport(netfox)
import netfox

private func import_netfox_start() {
    let nfx = NFX.sharedInstance()

    // Only keep newsapi.org traffic in the log. Images, fonts, and other
    // static assets clutter the list and make it hard to spot API calls.
    nfx.ignoreURLs([
        // Generic asset extensions
        ".png", ".jpg", ".jpeg", ".gif", ".webp", ".svg",
        ".woff", ".woff2", ".ttf", ".otf",
        ".css", ".js",
        // Common image CDNs articles link to
        "cloudinary.com",
        "images.unsplash.com",
        "media.cnn.com",
        "ichef.bbci.co.uk",
        "i.guim.co.uk",
        "static.reuters.com"
    ])

    nfx.start()
}
#endif

#if DEBUG && canImport(FLEX)
import FLEX

private func import_flex_toggle() {
    FLEXManager.shared.toggleExplorer()
}
#endif
