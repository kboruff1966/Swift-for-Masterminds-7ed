//
//  PL_4_62_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_62_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_62_View()
}

// Listing 4-62: Removing and replacing elements
#Playground {

    var fruits = ["Banana", "Orange", "Apple", "Banana", "Banana"]

    fruits.removeSubrange(1...2)
    fruits.replaceSubrange(0..<2, with: ["Cherry", "Cherry"])

    print(fruits)  // "["Cherry", "Cherry", "Banana"]"

}
