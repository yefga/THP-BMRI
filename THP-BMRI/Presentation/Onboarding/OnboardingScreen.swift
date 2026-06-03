//
//  OnboardingScreen.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import SnapKit

/// First-run walkthrough. A horizontally paged scroll view introduces the app,
/// with a glass "Get Started" button floating over the content.
final class OnboardingScreen: UIViewController, OnboardingViewProtocol {

    var presenter: OnboardingPresenterProtocol?

    private let scrollView = UIScrollView()
    private let pageStack = UIStackView()
    private let pageControl = UIPageControl()
    private let getStartedButton = UIButton(type: .system)
    private let glassBackground = GlassBackgroundView(cornerRadius: Theme.Radius.lrg)

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Theme.Color.background
        buildLayout()
        presenter?.viewDidLoad()
    }

    func showPages(_ pages: [OnboardingPage]) {
        pageStack.arrangedSubviews.forEach { $0.removeFromSuperview() }
        pageControl.numberOfPages = pages.count
        for page in pages {
            let pageView = OnboardingPageView(page: page)
            pageStack.addArrangedSubview(pageView)
            pageView.snp.makeConstraints { $0.width.equalTo(view) }
        }
    }

    private func buildLayout() {
        scrollView.isPagingEnabled = true
        scrollView.showsHorizontalScrollIndicator = false
        scrollView.delegate = self
        view.addSubview(scrollView)
        scrollView.snp.makeConstraints { $0.edges.equalToSuperview() }

        pageStack.axis = .horizontal
        scrollView.addSubview(pageStack)
        pageStack.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.height.equalToSuperview()
        }

        getStartedButton.setTitle("Get Started", for: .normal)
        getStartedButton.titleLabel?.font = Theme.Font.headline()
        getStartedButton.setTitleColor(Theme.Color.accent, for: .normal)
        getStartedButton.addTarget(self, action: #selector(getStartedTapped), for: .touchUpInside)

        view.addSubview(glassBackground)
        glassBackground.setContent(getStartedButton, padding: Theme.Spacing.sml)
        glassBackground.snp.makeConstraints { make in
            make.leading.trailing.equalTo(view.safeAreaLayoutGuide).inset(Theme.Spacing.lrg)
            make.bottom.equalTo(view.safeAreaLayoutGuide).inset(Theme.Spacing.lrg)
            make.height.equalTo(54)
        }

        pageControl.currentPageIndicatorTintColor = Theme.Color.accent
        pageControl.pageIndicatorTintColor = Theme.Color.separator
        view.addSubview(pageControl)
        pageControl.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalTo(glassBackground.snp.top).offset(-Theme.Spacing.lrg)
        }
    }

    @objc private func getStartedTapped() {
        presenter?.didTapGetStarted()
    }
}

extension OnboardingScreen: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView.frame.width > 0 else { return }
        pageControl.currentPage = Int(round(scrollView.contentOffset.x / scrollView.frame.width))
    }
}
