//
//  UI_11_3_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import SwiftUI

// Listing 11-3: Processing the user's URLs
struct UI_11_3_View: View {

    @Environment(\.openURL) var openURL
    @State private var searchURL = ""

    var body: some View {
        VStack {
            HStack {
                
                TextField("Insert URL", text: $searchURL)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                    .autocorrectionDisabled(true)
                
                Button("Open") {
                    
                    let search = searchURL.trimmingCharacters(in: .whitespaces)

                    guard !search.isEmpty,
                          var components = URLComponents(string: search) else { return }

                    components.scheme = "https"

                    if let newURL = components.url {
                        openURL(newURL)
                    }

                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .glassEffect(.regular)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    UI_11_3_View()
}
