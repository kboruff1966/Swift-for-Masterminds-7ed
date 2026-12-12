//
//  UI_11_6_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/11/26.
//

import MyLibrary
import SwiftUI
import WebKit

// Listing 11-6: Allowing the user to load a website
struct UI_11_6_View: View {

    @State private var appData = WebPageData()
    @State private var searchURL = ""

    var body: some View {
        VStack {

            TextField("Insert Domain", text: $searchURL)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .autocorrectionDisabled(true)
                .onSubmit {
                    appData.loadPage(domain: searchURL)
                }
                .padding()
                .glassEffect(.regular)

            WebView(appData.page)
                // Listing 11-7: Updating the URL in the text field
                .onChange(of: appData.page.url) {
                    searchURL = appData.page.url?.absoluteString ?? searchURL
                }
        }
    }
}

#Preview {
    UI_11_6_View()
}
