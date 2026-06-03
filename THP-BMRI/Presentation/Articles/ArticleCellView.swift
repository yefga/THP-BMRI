//
//  ArticleCellView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// An article row: thumbnail, headline, and a source · time-ago caption.
final class ArticleCellView: UITableViewCell {

    private let thumbnail = UIImageView()
    private let titleLabel = UILabel()
    private let metaLabel = UILabel()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        build()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        build()
    }

    func configure(with article: Article) {
        titleLabel.text = article.title
        thumbnail.setImage(urlString: article.imageURL,
                           placeholder: UIImage(systemName: "photo"))

        var parts: [String] = []
        if let source = article.sourceName, !source.isEmpty { parts.append(source) }
        if let date = article.publishedAt { parts.append(date.relativeDescription()) }
        metaLabel.text = parts.joined(separator: " · ")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        thumbnail.image = nil
    }

    private func build() {
        accessoryType = .disclosureIndicator

        thumbnail.contentMode = .scaleAspectFill
        thumbnail.clipsToBounds = true
        thumbnail.layer.cornerRadius = Theme.Radius.sml
        thumbnail.backgroundColor = Theme.Color.secondaryBackground
        thumbnail.tintColor = Theme.Color.separator

        titleLabel.font = Theme.Font.headline()
        titleLabel.textColor = Theme.Color.label
        titleLabel.numberOfLines = 3

        metaLabel.font = Theme.Font.caption()
        metaLabel.textColor = Theme.Color.secondaryLabel

        let textStack = UIStackView(arrangedSubviews: [titleLabel, metaLabel])
        textStack.axis = .vertical
        textStack.spacing = Theme.Spacing.xxs

        contentView.addSubviews(thumbnail, textStack)
        thumbnail.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(Theme.Spacing.mdm)
            make.top.greaterThanOrEqualToSuperview().inset(Theme.Spacing.sml)
            make.centerY.equalToSuperview()
            make.size.equalTo(72)
        }
        textStack.snp.makeConstraints { make in
            make.leading.equalTo(thumbnail.snp.trailing).offset(Theme.Spacing.sml)
            make.trailing.equalToSuperview().inset(Theme.Spacing.mdm)
            make.top.equalToSuperview().inset(Theme.Spacing.sml)
            make.bottom.equalToSuperview().inset(Theme.Spacing.sml)
        }
    }
}
