//
//  CategoryCellView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// A category row: a tinted glyph badge, the category name, and a chevron.
final class CategoryCellView: UITableViewCell {

    private let badgeView = UIView()
    private let iconView = UIImageView()
    private let titleLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        build()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        build()
    }

    func configure(with category: Category) {
        iconView.image = UIImage(systemName: category.iconName)
        titleLabel.text = category.title
    }

    private func build() {
        accessoryType = .disclosureIndicator
        selectionStyle = .default

        badgeView.backgroundColor = Theme.Color.accent.withAlphaComponent(0.12)
        badgeView.layer.cornerRadius = Theme.Radius.mdm
        badgeView.layer.cornerCurve = .continuous

        iconView.tintColor = Theme.Color.accent
        iconView.contentMode = .scaleAspectFit

        titleLabel.font = Theme.Font.headline()
        titleLabel.textColor = Theme.Color.label

        contentView.addSubviews(badgeView, titleLabel)
        badgeView.addSubviews(iconView)

        badgeView.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(Theme.Spacing.mdm)
            make.centerY.equalToSuperview()
            make.size.equalTo(44)
            make.top.bottom.equalToSuperview().inset(Theme.Spacing.sml)
        }
        iconView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.size.equalTo(22)
        }
        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(badgeView.snp.trailing).offset(Theme.Spacing.mdm)
            make.trailing.equalToSuperview().inset(Theme.Spacing.mdm)
            make.centerY.equalToSuperview()
        }
    }
}
