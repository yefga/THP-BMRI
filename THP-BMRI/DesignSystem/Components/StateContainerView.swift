//
//  StateContainerView.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// The four states every list screen moves through. Capturing them in one enum
/// keeps Sources and Articles consistent and their view code tiny.
enum ListState {
    case loading
    case content
    case empty(icon: String, title: String, message: String)
    case failure(NetworkError)
}

/// Hosts a screen's content (a table view) and swaps in skeleton / empty / error
/// overlays as the state changes. This is the DRY home for the brief's
/// shimmer / empty / error / timeout requirements.
final class StateContainerView: UIView {

    /// Add your table view (or any content) here.
    let contentView = UIView()
    var onRetry: (() -> Void)?

    private lazy var skeletonView = SkeletonListView()
    private lazy var emptyView = EmptyView()
    private lazy var errorView: ErrorView = {
        let view = ErrorView()
        view.onRetry = { [weak self] in self?.onRetry?() }
        return view
    }()

    init() {
        super.init(frame: .zero)
        backgroundColor = Theme.Color.background
        addSubview(contentView)
        contentView.snp.makeConstraints { $0.edges.equalToSuperview() }
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    func apply(_ state: ListState) {
        switch state {
        case .loading:
            show(skeletonView)
        case .content:
            clearOverlays()
            contentView.isHidden = false
        case .empty(let icon, let title, let message):
            emptyView.configure(icon: icon, title: title, message: message)
            show(emptyView)
        case .failure(let error):
            errorView.configure(with: error)
            show(errorView)
        }
    }

    private func show(_ overlay: UIView) {
        clearOverlays()
        contentView.isHidden = true
        addSubview(overlay)
        overlay.snp.makeConstraints { $0.edges.equalToSuperview() }
    }

    private func clearOverlays() {
        [skeletonView, emptyView, errorView].forEach { $0.removeFromSuperview() }
    }
}
