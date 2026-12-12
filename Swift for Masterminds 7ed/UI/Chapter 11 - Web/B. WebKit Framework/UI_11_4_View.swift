//
//  UI_11_4_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/11/26.
//

import SwiftUI
import WebKit

// Listing 11-4: Loading a website with a WebView view
struct UI_11_4_View: View {

    let url = URL(string: "https://www.formasterminds.com")!

    var body: some View {
        WebView(url: url)
    }
}

#Preview {
    UI_11_4_View()
}
