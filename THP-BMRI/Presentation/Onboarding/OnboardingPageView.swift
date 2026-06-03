//
//  OnboardingPageView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// One full-width onboarding slide: a big glyph, a title, and a sentence.
final class OnboardingPageView: UIView {

    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let messageLabel = UILabel()

    init(page: OnboardingPage) {
        super.init(frame: .zero)
        build()
        configure(with: page)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        build()
    }

    private func configure(with page: OnboardingPage) {
        iconView.image = UIImage(systemName: page.icon)
        titleLabel.text = page.title
        messageLabel.text = page.message
    }

    private func build() {
        iconView.tintColor = Theme.Color.accent
        iconView.contentMode = .scaleAspectFit
        iconView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 96, weight: .semibold)

        titleLabel.font = Theme.Font.title()
        titleLabel.textColor = Theme.Color.label
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0

        messageLabel.font = Theme.Font.body()
        messageLabel.textColor = Theme.Color.secondaryLabel
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0

        let stack = UIStackView(arrangedSubviews: [iconView, titleLabel, messageLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = Theme.Spacing.lrg
        addSubview(stack)
        stack.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.xlg)
        }
        iconView.snp.makeConstraints { $0.height.equalTo(110) }
    }
}
