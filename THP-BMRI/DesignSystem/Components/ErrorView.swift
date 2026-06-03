//
//  ErrorView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// Full-screen error state with a retry button. It renders any `NetworkError`,
/// and gives the timeout case its own icon/copy as the brief asks for a distinct
/// "fetch timed out" design.
final class ErrorView: UIView {

    var onRetry: (() -> Void)?

    private let iconView = UIImageView()
    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    private let retryButton = UIButton(type: .system)

    init() {
        super.init(frame: .zero)
        build()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        build()
    }

    func configure(with error: NetworkError) {
        let isTimeout = error.isTimeout
        let symbol = isTimeout ? "clock.arrow.circlepath" : (error.isConnectivity ? "wifi.slash" : "exclamationmark.triangle")
        iconView.image = UIImage(systemName: symbol)
        titleLabel.text = error.title
        messageLabel.text = error.userMessage
    }

    private func build() {
        backgroundColor = Theme.Color.background

        iconView.tintColor = Theme.Color.secondaryLabel
        iconView.contentMode = .scaleAspectFit
        iconView.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 52, weight: .regular)

        titleLabel.font = Theme.Font.headline()
        titleLabel.textColor = Theme.Color.label
        titleLabel.textAlignment = .center

        messageLabel.font = Theme.Font.body()
        messageLabel.textColor = Theme.Color.secondaryLabel
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0

        retryButton.setTitle("Try Again", for: .normal)
        retryButton.titleLabel?.font = Theme.Font.headline()
        retryButton.addTarget(self, action: #selector(retryTapped), for: .touchUpInside)

        let stack = UIStackView(arrangedSubviews: [iconView, titleLabel, messageLabel, retryButton])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = Theme.Spacing.sml
        stack.setCustomSpacing(Theme.Spacing.lrg, after: messageLabel)
        addSubview(stack)
        stack.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.xlg)
        }
        iconView.snp.makeConstraints { $0.height.equalTo(60) }
    }

    @objc private func retryTapped() {
        onRetry?()
    }
}
