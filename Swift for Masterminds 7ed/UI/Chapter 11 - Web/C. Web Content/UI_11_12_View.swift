//
//  UI_11_12_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/12/26.
//

import MyLibrary
import SwiftUI

// Listing 11-12: Listing the values from the document
struct UI_11_12_View: View {

    @State private var appData = JsonDocumentData()

    var body: some View {
        VStack {
            List {
                ForEach(appData.listOfPosts) { post in
                    VStack(alignment: .leading) {
                        Text(post.title)
                            .bold()
                        Text(post.body)
                    }
                    .padding(5)
                }
            }
            .listStyle(.plain)
        }
        .padding()
    }

}

#Preview {
    UI_11_12_View()
}
