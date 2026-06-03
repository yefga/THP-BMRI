//
//  Log.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation
import os

/// Small logging facade so the rest of the app never talks to `os.Logger` /
/// `os_log` directly. On iOS 14+ it uses the modern `Logger`; older systems
/// fall back to `os_log`. Categories keep network/ui/data noise separable in
/// Console.app.
enum Log {

    enum Category: String {
        case app
        case network
        case data
        case interface
    }

    static let app = Log.make(.app)
    static let network = Log.make(.network)
    static let data = Log.make(.data)
    static let interface = Log.make(.interface)

    private static let subsystem = Bundle.main.bundleIdentifier ?? "com.thp.bmri.app"

    static func make(_ category: Category) -> LogChannel {
        LogChannel(subsystem: subsystem, category: category.rawValue)
    }
}

struct LogChannel {

    private let osLog: OSLog
    private let modern: Any?

    init(subsystem: String, category: String) {
        self.osLog = OSLog(subsystem: subsystem, category: category)
        if #available(iOS 14.0, *) {
            self.modern = Logger(subsystem: subsystem, category: category)
        } else {
            self.modern = nil
        }
    }

    func debug(_ message: @autoclosure () -> String) {
        emit(message(), level: .debug)
    }

    func info(_ message: @autoclosure () -> String) {
        emit(message(), level: .info)
    }

    func error(_ message: @autoclosure () -> String) {
        emit(message(), level: .error)
    }

    private func emit(_ message: String, level: OSLogType) {
        if #available(iOS 14.0, *), let logger = modern as? Logger {
            switch level {
            case .debug: logger.debug("\(message, privacy: .public)")
            case .info: logger.info("\(message, privacy: .public)")
            case .error: logger.error("\(message, privacy: .public)")
            default: logger.log("\(message, privacy: .public)")
            }
        } else {
            os_log("%{public}@", log: osLog, type: level, message)
        }
    }
}
