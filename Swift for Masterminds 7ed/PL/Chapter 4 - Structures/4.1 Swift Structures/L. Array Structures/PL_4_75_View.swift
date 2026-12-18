//
//  PL_4_75_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_75_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_75_View()
}

// Listing 4-75: Getting the first value of an array
#Playground {

    let ages = [32, 540, 12, 27]
    if let firstAge = ages.first {
        print("The first person is \(firstAge) years old")  // "The first person is 32 years old"
    }

}
