//
//  UIKit+Extensions.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// Cells get a free reuse identifier from their type name, plus typed
/// register/dequeue helpers so call sites never juggle stringly-typed IDs.
protocol Reusable: AnyObject {
    static var reuseID: String { get }
}

extension Reusable {
    static var reuseID: String { String(describing: self) }
}

extension UITableViewCell: Reusable {}
extension UICollectionViewCell: Reusable {}

extension UITableView {
    func register<T: UITableViewCell>(_ type: T.Type) {
        register(type, forCellReuseIdentifier: type.reuseID)
    }

    func dequeue<T: UITableViewCell>(_ type: T.Type, for indexPath: IndexPath) -> T {
        guard let cell = dequeueReusableCell(withIdentifier: type.reuseID, for: indexPath) as? T else {
            fatalError("Could not dequeue \(type.reuseID)")
        }
        return cell
    }
}

extension UIView {
    /// Add several subviews in one call, ready for Auto Layout.
    func addSubviews(_ views: UIView...) {
        views.forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            addSubview($0)
        }
    }
}

extension Date {
    /// Compact, human "2h ago" style stamp for article rows.
    func relativeDescription(relativeTo now: Date = Date()) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated
        return formatter.localizedString(for: self, relativeTo: now)
    }
}
