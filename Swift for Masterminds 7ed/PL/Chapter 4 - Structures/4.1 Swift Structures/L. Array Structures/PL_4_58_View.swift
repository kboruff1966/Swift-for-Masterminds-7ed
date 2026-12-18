//
//  PL_4_58_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_58_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_58_View()
}

// Listing 4-58: Selecting a random value from an array
#Playground {

    let fruits = ["Banana", "Orange", "Apple"]
    
    if let randomValue = fruits.randomElement() {
        print("The selected value is: \(randomValue)")
    }

}
