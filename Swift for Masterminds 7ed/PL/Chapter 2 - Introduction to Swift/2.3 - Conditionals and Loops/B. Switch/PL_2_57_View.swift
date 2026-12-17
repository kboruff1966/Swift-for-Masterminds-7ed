//
//  PL_2_57_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_57_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_57_View()
}

// Listing 2-57: Matching only the second value of a tuple
#Playground {

    var message = ""
    var ages = (10, 30)

    switch ages {
    case (_, 20):
        message = "Too close"
    case (_, 30):
        message = "The right age"  // "The right age"
    case (_, 40):
        message = "Too far"
    default:
        message = "Way too far"
    }

}
