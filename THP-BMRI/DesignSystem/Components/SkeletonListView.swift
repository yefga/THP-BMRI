//
//  SkeletonListView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// The loading state for list screens: a stack of shimmering rows that roughly
/// matches the real cell layout, so the transition to real content is calm.
final class SkeletonListView: UIView {

    init(rowCount: Int = 8) {
        super.init(frame: .zero)
        backgroundColor = Theme.Color.background
        build(rowCount: rowCount)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    private func build(rowCount: Int) {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = Theme.Spacing.mdm
        addSubview(stack)
        stack.snp.makeConstraints { make in
            make.top.equalTo(safeAreaLayoutGuide).offset(Theme.Spacing.mdm)
            make.leading.trailing.equalToSuperview().inset(Theme.Spacing.mdm)
        }
        (0..<rowCount).forEach { _ in stack.addArrangedSubview(makeRow()) }
    }

    private func makeRow() -> UIView {
        let container = UIView()

        let thumb = ShimmerView()
        let title = ShimmerView()
        let subtitle = ShimmerView()
        container.addSubviews(thumb, title, subtitle)

        thumb.snp.makeConstraints { make in
            make.leading.top.bottom.equalToSuperview()
            make.size.equalTo(64)
        }
        title.snp.makeConstraints { make in
            make.top.equalTo(thumb)
            make.leading.equalTo(thumb.snp.trailing).offset(Theme.Spacing.sml)
            make.trailing.equalToSuperview()
            make.height.equalTo(16)
        }
        subtitle.snp.makeConstraints { make in
            make.top.equalTo(title.snp.bottom).offset(Theme.Spacing.xss)
            make.leading.equalTo(title)
            make.trailing.equalToSuperview().inset(Theme.Spacing.xlg)
            make.height.equalTo(12)
        }
        container.snp.makeConstraints { make in
            make.height.equalTo(64)
        }
        return container
    }
}
