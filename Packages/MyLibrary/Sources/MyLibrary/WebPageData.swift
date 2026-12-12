//
//  File.swift
//  MyLibrary
//
//  Created by Keith Boruff on 12/11/26.
//

import SwiftUI
import WebKit

@MainActor
@Observable
public class WebPageData {

    public var page = WebPage()

    public init() {}

    public func loadPage(domain: String) {

        let search = domain.trimmingCharacters(in: .whitespaces)

        guard !search.isEmpty,
            var components = URLComponents(string: search)
        else { return }

        components.scheme = "https"

        if let newURL = components.url {
            page.load(newURL)
        }
    }
}
