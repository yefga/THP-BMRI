//
//  ArticleDetailScreen.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import UIKit
import WebKit
import SnapKit

/// Shows the full article in a web view, with a thin progress bar, a share button,
/// and a graceful error/empty state if the page can't load.
final class ArticleDetailScreen: UIViewController, ArticleDetailViewProtocol {

    var presenter: ArticleDetailPresenterProtocol?

    private let webView = WKWebView()
    private let progressBar = UIProgressView(progressViewStyle: .bar)
    private let errorView = ErrorView()
    private var progressObservation: NSKeyValueObservation?

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = Theme.Color.background
        setupViews()
        presenter?.viewDidLoad()
    }

    func load(_ url: URL) {
        errorView.isHidden = true
        webView.load(URLRequest(url: url))
    }

    func showLoading(_ isLoading: Bool) {
        progressBar.isHidden = !isLoading
    }

    func showInvalidURL() {
        errorView.configure(with: .invalidResponse)
        errorView.isHidden = false
    }

    private func setupViews() {
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            barButtonSystemItem: .action, target: self, action: #selector(shareTapped))

        webView.navigationDelegate = self
        view.addSubview(webView)
        webView.snp.makeConstraints { $0.edges.equalToSuperview() }

        progressBar.progressTintColor = Theme.Color.accent
        view.addSubview(progressBar)
        progressBar.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide)
            make.leading.trailing.equalToSuperview()
        }

        errorView.isHidden = true
        errorView.onRetry = { [weak self] in self?.presenter?.viewDidLoad() }
        view.addSubview(errorView)
        errorView.snp.makeConstraints { $0.edges.equalToSuperview() }

        progressObservation = webView.observe(\.estimatedProgress, options: .new) { [weak self] webView, _ in
            self?.progressBar.setProgress(Float(webView.estimatedProgress), animated: true)
        }
    }

    @objc private func shareTapped() {
        presenter?.didTapShare()
    }
}

extension ArticleDetailScreen: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        presenter?.didStartLoading()
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        presenter?.didFinishLoading()
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        presenter?.didFailLoading()
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        presenter?.didFailLoading()
    }
}
