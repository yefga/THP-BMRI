//
//  SourceCellView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// A source row: outlet name, a short description, and a country/category caption.
final class SourceCellView: UITableViewCell {

    private let nameLabel = UILabel()
    private let summaryLabel = UILabel()
    private let metaLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        build()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        build()
    }

    func configure(with source: NewsSource) {
        nameLabel.text = source.name
        summaryLabel.text = source.summary
        summaryLabel.isHidden = source.summary.isEmpty
        let meta = [source.category.capitalized, source.country.uppercased()]
            .filter { !$0.isEmpty }
            .joined(separator: " · ")
        metaLabel.text = meta
        metaLabel.isHidden = meta.isEmpty
    }

    private func build() {
        accessoryType = .disclosureIndicator

        nameLabel.font = Theme.Font.headline()
        nameLabel.textColor = Theme.Color.label
        nameLabel.numberOfLines = 2

        summaryLabel.font = Theme.Font.body()
        summaryLabel.textColor = Theme.Color.secondaryLabel
        summaryLabel.numberOfLines = 2

        metaLabel.font = Theme.Font.caption()
        metaLabel.textColor = Theme.Color.accent

        let stack = UIStackView(arrangedSubviews: [nameLabel, summaryLabel, metaLabel])
        stack.axis = .vertical
        stack.spacing = Theme.Spacing.xxs
        contentView.addSubview(stack)
        stack.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(
                top: Theme.Spacing.sml, left: Theme.Spacing.mdm,
                bottom: Theme.Spacing.sml, right: Theme.Spacing.mdm))
        }
    }
}
