//
//  SwiftUI_11_2_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import SwiftUI

// Listing 11-2: Opening URLs from code
struct SwiftUI_11_2_View: View {

    @Environment(\.openURL) var openURL
    @State private var searchURL = "https://www.formasterminds.com"

    var body: some View {
        VStack {
            Button("Open Web") {
                if let url = URL(string: searchURL) { openURL(url) }
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    SwiftUI_11_2_View()
}
