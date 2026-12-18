//
//  PL_4_73_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_73_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_73_View()
}

// Listing 4-73: Sorting strings according to the number of characters
#Playground {

    var fruits = ["Apple", "Blueberry", "Banana", "Grape"]
    var newArray = fruits.sorted(by: { $0.count < $1.count })
    print(newArray)  // ["Apple", "Grape", "Banana", "Blueberry"]
}
