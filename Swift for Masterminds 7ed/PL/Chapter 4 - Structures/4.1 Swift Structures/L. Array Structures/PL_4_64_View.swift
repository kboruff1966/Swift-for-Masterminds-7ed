//
//  PL_4_64_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_64_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_64_View()
}

// Listing 4-64: Filtering the values of an array
#Playground {

    var fruits = ["Apple", "Grape", "Banana", "Grape"]
    var filteredArray = fruits.filter { $0 != "Grape" }
    print(filteredArray)  // "["Apple", "Banana"]"

}
