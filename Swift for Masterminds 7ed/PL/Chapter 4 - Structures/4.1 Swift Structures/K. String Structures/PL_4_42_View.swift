//
//  PL_4_42_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_42_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_42_View()
}

// Listing 4-42: Implementing String methods
#Playground {

    let text = "Hello World"
    
    if text.hasSuffix("World") {
        print(text.uppercased())  // "HELLO WORLD"
    }

}
