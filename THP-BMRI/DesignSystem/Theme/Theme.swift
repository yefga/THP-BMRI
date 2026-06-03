//
//  Theme.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// One place for the app's look. Colours lean on system semantics so light/dark
/// mode come for free, and spacing/typography are tokenised so screens stay
/// consistent.
enum Theme {

    enum Color {
        static let accent = UIColor(named: "AccentColor") ?? .systemBlue
        static let background = UIColor.systemBackground
        static let secondaryBackground = UIColor.secondarySystemBackground
        static let label = UIColor.label
        static let secondaryLabel = UIColor.secondaryLabel
        static let separator = UIColor.separator
        static let skeleton = UIColor.secondarySystemFill
        static let skeletonHighlight = UIColor.tertiarySystemFill
    }

    enum Spacing {
        static let xxs: CGFloat = 4
        static let xss: CGFloat = 8
        static let sml: CGFloat = 12
        static let mdm: CGFloat = 16
        static let lrg: CGFloat = 24
        static let xlg: CGFloat = 32
    }

    enum Radius {
        static let sml: CGFloat = 8
        static let mdm: CGFloat = 12
        static let lrg: CGFloat = 20
    }

    enum Font {
        static func title() -> UIFont { .systemFont(ofSize: 28, weight: .bold) }
        static func headline() -> UIFont { .systemFont(ofSize: 17, weight: .semibold) }
        static func body() -> UIFont { .systemFont(ofSize: 15, weight: .regular) }
        static func caption() -> UIFont { .systemFont(ofSize: 13, weight: .regular) }
    }
}
