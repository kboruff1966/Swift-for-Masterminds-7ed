//
//  PL_4_63_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_63_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_63_View()
}

// Listing 4-63: Initializing an array with elements of the same value
#Playground {

    var fruits = ["Banana", "Orange", "Apple"]

    let total = fruits.count
    let newArray = Array(repeating: "Cherry", count: total)
    fruits.replaceSubrange(0..<total, with: newArray)

    print(fruits)  // "["Cherry", "Cherry", "Cherry"]"

}
