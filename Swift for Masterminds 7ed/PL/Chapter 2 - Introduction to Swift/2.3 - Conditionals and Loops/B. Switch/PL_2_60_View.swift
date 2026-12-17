//
//  PL_2_60_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_60_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_60_View()
}

// Listing 2-60: Implementing the switch statement as an expression
#Playground {

    var age = 19
    let message =
        switch age {
        case 13:
            "Happy Bar Mitzvah!"
        case 16:
            "Sweet Sixteen!"
        case 21:
            "Welcome to Adulthood!"
        default:
            "Happy Birthday!"  // "Happy Birthday!"
        }

}
