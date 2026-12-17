//
//  PL_2_56_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_56_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_56_View()
}

// Listing 2-56: Matching a tuple in a switch statement
#Playground {

    var message = ""
    var ages = (10, 30)

    switch ages {
    case (10, 20):
        message = "Too close"
    case (10, 30):
        message = "The right age"  // "The right age"
    case (10, 40):
        message = "Too far"
    default:
        message = "Way too far"
    }

}
