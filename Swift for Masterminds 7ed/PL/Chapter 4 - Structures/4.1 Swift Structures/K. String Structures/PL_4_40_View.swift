//
//  PL_4_40_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_40_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_40_View()
}

// Listing 4-40: Getting a range of characters
#Playground {

    var text = "Hello World"
    var start = text.startIndex
    var end = text.firstIndex(of: " ") ?? text.endIndex

    print("First word is \(text[start..<end])")  //"First word is Hello"

}
