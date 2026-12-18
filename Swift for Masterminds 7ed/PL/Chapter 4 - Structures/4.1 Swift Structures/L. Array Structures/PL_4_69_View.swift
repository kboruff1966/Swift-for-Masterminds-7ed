//
//  PL_4_69_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_69_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_69_View()
}

// Listing 4-69: Reversing the elements of an array
#Playground {

    var fruits = ["Apple", "Blueberry", "Banana"]
    var array = Array(fruits.reversed())  // ["Banana", "Blueberry", "Apple"]
}
