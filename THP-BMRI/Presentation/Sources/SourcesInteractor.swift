//
//  SourcesInteractor.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Foundation

/// Fetches the sources for a category via the use case.
final class SourcesInteractor: SourcesInteractorProtocol {

    private let fetchSourcesUseCase: FetchSourcesUseCase

    init(fetchSourcesUseCase: FetchSourcesUseCase) {
        self.fetchSourcesUseCase = fetchSourcesUseCase
    }

    func fetchSources(
        category: String,
        completion: @escaping (Result<[NewsSource], NetworkError>) -> Void
    ) {
        fetchSourcesUseCase.execute(category: category, completion: completion)
    }
}
