//
//  ShimmerView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit

/// A single shimmering placeholder block. Drop it anywhere you'd show content
/// that's still loading; it animates a soft highlight sweeping left to right.
final class ShimmerView: UIView {

    private let gradient = CAGradientLayer()
    private static let animationKey = "shimmer"

    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }

    private func setup() {
        backgroundColor = Theme.Color.skeleton
        layer.cornerRadius = Theme.Radius.sml
        layer.masksToBounds = true

        let light = Theme.Color.skeleton.cgColor
        let bright = Theme.Color.skeletonHighlight.cgColor
        gradient.colors = [light, bright, light]
        gradient.locations = [0.0, 0.5, 1.0]
        gradient.startPoint = CGPoint(x: 0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1, y: 0.5)
        layer.addSublayer(gradient)
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradient.frame = bounds
    }

    func startAnimating() {
        guard gradient.animation(forKey: Self.animationKey) == nil else { return }
        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [-1.0, -0.5, 0.0]
        animation.toValue = [1.0, 1.5, 2.0]
        animation.duration = 1.2
        animation.repeatCount = .infinity
        gradient.add(animation, forKey: Self.animationKey)
    }

    func stopAnimating() {
        gradient.removeAnimation(forKey: Self.animationKey)
    }

    override func didMoveToWindow() {
        super.didMoveToWindow()
        if window != nil { startAnimating() } else { stopAnimating() }
    }
}
