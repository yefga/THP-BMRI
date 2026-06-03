//
//  SourcesContract.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

// VIPER contract for the sources module.

protocol SourcesViewProtocol: AnyObject {
    func display(_ sources: [NewsSource], hasMore: Bool)
    func showState(_ state: ListState)
}

protocol SourcesPresenterProtocol: AnyObject {
    func viewDidLoad()
    func didTapRetry()
    func didSearch(query: String)
    func didReachBottom()
    func didSelectSource(at index: Int)
}

protocol SourcesInteractorProtocol: AnyObject {
    func fetchSources(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    )
}

protocol SourcesRouterProtocol: AnyObject {
    func routeToArticles(source: NewsSource)
}
