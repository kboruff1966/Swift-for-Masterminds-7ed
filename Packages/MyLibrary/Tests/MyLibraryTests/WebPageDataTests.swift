//
//  WebPageDataTests.swift
//  MyLibrary
//

import Testing
import WebKit
@testable import MyLibrary

@MainActor
struct WebPageDataTests {

    @Test func newInstanceHasNoPageLoaded() {
        let data = WebPageData()

        #expect(data.page.url == nil)
        #expect(!data.page.isLoading)
    }

    // Blank input should be rejected by the guard and never reach the web view.
    @Test(arguments: ["", " ", "     "])
    func blankDomainDoesNotLoad(domain: String) {
        let data = WebPageData()

        data.loadPage(domain: domain)

        #expect(data.page.url == nil)
        #expect(!data.page.isLoading)
    }

    // A real domain should start a navigation over HTTPS.
    @Test func validDomainStartsHTTPSNavigation() async throws {
        let data = WebPageData()

        data.loadPage(domain: "  https://www.apple.com  ")

        // Navigation is asynchronous, so poll briefly for the URL to be committed.
        for _ in 0..<50 where data.page.url == nil {
            try await Task.sleep(for: .milliseconds(100))
        }

        let url = try #require(data.page.url)
        #expect(url.scheme == "https")
        #expect(url.host() == "www.apple.com")
    }
}
