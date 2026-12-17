//
//  PL_4_41_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_41_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_41_View()
}

// Listing 4-41: Working with ranges of characters
#Playground {

    var text = "Hello World"
    var start = text.startIndex
    var findIndex = text.firstIndex(of: " ")

    if let end = findIndex {
        text.replaceSubrange(start..<end, with: "Goodbye")  // "Goodbye World"
    }

    findIndex = text.firstIndex(of: " ")
    
    if let start = findIndex {
        text.removeSubrange(start...)  // "Goodbye"
    }

}
