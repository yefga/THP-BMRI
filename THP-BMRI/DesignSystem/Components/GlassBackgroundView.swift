//
//  GlassBackgroundView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// A frosted "liquid glass" surface used for floating chrome (onboarding CTA,
/// card backgrounds). On iOS 26 it uses the real `UIGlassEffect`; older systems
/// fall back to a standard blur so the design degrades gracefully down to our
/// iOS 13 floor.
final class GlassBackgroundView: UIView {

    private let effectView: UIVisualEffectView

    init(cornerRadius: CGFloat = Theme.Radius.lrg) {
        self.effectView = GlassBackgroundView.makeEffectView()
        super.init(frame: .zero)
        setup(cornerRadius: cornerRadius)
    }

    required init?(coder: NSCoder) {
        self.effectView = GlassBackgroundView.makeEffectView()
        super.init(coder: coder)
        setup(cornerRadius: Theme.Radius.lrg)
    }

    private func setup(cornerRadius: CGFloat) {
        layer.cornerRadius = cornerRadius
        layer.cornerCurve = .continuous
        clipsToBounds = true

        effectView.layer.cornerRadius = cornerRadius
        effectView.layer.cornerCurve = .continuous
        effectView.clipsToBounds = true
        addSubview(effectView)
        effectView.snp.makeConstraints { $0.edges.equalToSuperview() }
    }

    /// Adds content above the glass surface, pinned with optional padding.
    func setContent(_ content: UIView, padding: CGFloat = Theme.Spacing.mdm) {
        effectView.contentView.addSubview(content)
        content.snp.makeConstraints { $0.edges.equalToSuperview().inset(padding) }
    }

    private static func makeEffectView() -> UIVisualEffectView {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            let glass = UIGlassEffect()
            return UIVisualEffectView(effect: glass)
        }
        #endif
        return UIVisualEffectView(effect: UIBlurEffect(style: .systemMaterial))
    }
}
