//
//  PL_2_54_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_54_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_54_View()
}

// Listing 2-54: Checking conditions with switch
#Playground {

    var age = 19
    var message = ""

    switch age {
    case 13:
        message = "Happy Bar Mitzvah!"
    case 16:
        message = "Sweet Sixteen!"
    case 21:
        message = "Welcome to Adulthood!"
    default:
        message = "Happy Birthday!"  // "Happy Birthday!"
    }

}
