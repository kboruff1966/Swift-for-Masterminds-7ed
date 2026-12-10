//
//  SwiftUI_11_1_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import SwiftUI

// Listing 11-1: Opening a website
struct SwiftUI_11_1_View: View {

    @State private var searchURL = "https://www.formasterminds.com"

    var body: some View {
        VStack {
            Link("Open Web", destination: URL(string: searchURL)!)
                .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    SwiftUI_11_1_View()
}
