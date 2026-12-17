//
//  PL_2_58_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_58_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_58_View()
}

// Listing 2-58: Capturing values with constants
#Playground {

    var message = ""
    var ages = (10, 20)

    switch ages {
    case (let x, 20):
        message = "Too close to \(x)"  // "Too close to 10"
    case (_, 30):
        message = "The right age"
    case (let x, 40):
        message = "Too far to \(x)"
    default:
        message = "Way too far"
    }
}
