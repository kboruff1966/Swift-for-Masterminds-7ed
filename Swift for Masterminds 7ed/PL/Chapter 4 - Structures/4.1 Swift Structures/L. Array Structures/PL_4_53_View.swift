//
//  PL_4_53_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_53_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_53_View()
}

// Listing 4-53: Reading indexes and values of an array
#Playground {

    let fruits = ["Banana", "Orange", "Apple"]
    var message = "My fruits:"

    for (myindex, myfruit) in fruits.enumerated() {
        message += " \(myindex + 1)-\(myfruit)"
    }

    print(message)  // "My fruits: 1-Banana 2-Orange 3-Apple"
}
