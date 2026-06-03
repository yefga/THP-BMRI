//
//  NetworkErrorSpec.swift
//  THP-BMRI
//
//  Created by Yefga on 03/06/26.
//  Copyright © 2026 Yefga. All rights reserved.
//

import Quick
import Nimble
@testable import THP_BMRI

final class NetworkErrorSpec: QuickSpec {
    override class func spec() {
        describe("NetworkError") {
            it("flags timeout for the dedicated timeout design") {
                expect(NetworkError.timeout.isTimeout) == true
                expect(NetworkError.noConnection.isTimeout) == false
            }

            it("treats timeout and no-connection as connectivity issues") {
                expect(NetworkError.timeout.isConnectivity) == true
                expect(NetworkError.noConnection.isConnectivity) == true
                expect(NetworkError.unauthorized.isConnectivity) == false
            }

            it("surfaces the API message for api errors") {
                let error = NetworkError.api(code: "parametersMissing", message: "Missing sources")
                expect(error.userMessage) == "Missing sources"
            }

            it("provides friendly copy for every case") {
                expect(NetworkError.unauthorized.userMessage).toNot(beEmpty())
                expect(NetworkError.rateLimited.userMessage).toNot(beEmpty())
                expect(NetworkError.server(status: 500).userMessage).toNot(beEmpty())
            }
        }
    }
}
