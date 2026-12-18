//
//  PL_4_54_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_54_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_54_View()
}

// Listing 4-54: Checking whether an array contains a value in a specific index
#Playground {

    let ages = [32, 540, 12, 27, 54]
    let index = 4

    if ages.indices.contains(index) {
        print("The value is: \(ages[index])")
    }
}
