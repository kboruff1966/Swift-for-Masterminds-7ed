//
//  UI_11_1_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import SwiftUI

// Listing 11-1: Opening a website
struct UI_11_1_View: View {

    let url = URL(string: "https://www.formasterminds.com")!

    var body: some View {
        VStack {
            
            Link("Open Web", destination: url)
                .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
    }
}

#Preview {
    UI_11_1_View()
}
