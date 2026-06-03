//
//  EndpointSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class EndpointSpec: QuickSpec {
    override class func spec() {
        describe("Endpoint") {
            // swiftlint:disable:next force_unwrapping
            let baseURL = URL(string: "https://newsapi.org/v2")!

            it("appends the path to the base URL") {
                let endpoint = Endpoint(path: "/top-headlines/sources")
                let url = endpoint.url(relativeTo: baseURL)
                expect(url?.absoluteString) == "https://newsapi.org/v2/top-headlines/sources"
            }

            it("tolerates a path without a leading slash") {
                let endpoint = Endpoint(path: "everything")
                let url = endpoint.url(relativeTo: baseURL)
                expect(url?.absoluteString) == "https://newsapi.org/v2/everything"
            }

            it("encodes query items") {
                let endpoint = Endpoint(
                    path: "/everything",
                    queryItems: [
                        URLQueryItem(name: "sources", value: "bbc-news"),
                        URLQueryItem(name: "page", value: "2")
                    ]
                )
                let url = endpoint.url(relativeTo: baseURL)
                expect(url?.absoluteString).to(contain("sources=bbc-news"))
                expect(url?.absoluteString).to(contain("page=2"))
            }
        }
    }
}
