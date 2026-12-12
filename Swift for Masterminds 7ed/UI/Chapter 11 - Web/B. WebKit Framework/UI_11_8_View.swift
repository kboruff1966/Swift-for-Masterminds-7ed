//
//  UI_11_8_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/12/26.
//

import MyLibrary
import SwiftUI
import WebKit

// Listing 11-8: Moving through the navigation history
struct UI_11_8_View: View {

    @State private var appData = WebPageData()
    @State private var searchURL = "www.formasterminds.com"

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
                .disabled(appData.page.isLoading)

            WebView(appData.page)
        }
        .onChange(of: appData.page.url) {
            searchURL = appData.page.url?.absoluteString ?? searchURL
        }
        .toolbar {
            ToolbarItem(placement: .bottomBar) {
                Button(
                    "Refresh",
                    systemImage: "arrow.clockwise",
                    action: {
                        appData.page.reload()
                    }
                )
                .disabled(appData.page.url == nil)
            }
            ToolbarSpacer(.flexible, placement: .bottomBar)
            ToolbarItemGroup(placement: .bottomBar) {
                Button(
                    "Back",
                    systemImage: "arrow.left",
                    action: {
                        if let previous = appData.page.backForwardList.backList
                            .last
                        {
                            appData.page.load(previous)
                        }
                    }
                )
                .disabled(appData.page.backForwardList.backList.isEmpty)

                Button(
                    "Forward",
                    systemImage: "arrow.right",
                    action: {
                        if let next = appData.page.backForwardList.forwardList
                            .first
                        {
                            appData.page.load(next)
                        }
                    }
                )
                .disabled(appData.page.backForwardList.forwardList.isEmpty)
            }
        }
    }

}

#Preview {
    UI_11_8_View()
}
