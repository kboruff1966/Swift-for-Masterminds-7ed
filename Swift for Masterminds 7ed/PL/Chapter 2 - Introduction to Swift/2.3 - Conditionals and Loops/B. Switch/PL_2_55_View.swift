//
//  PL_2_55_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/16/26.
//

import Playgrounds
import SwiftUI

struct PL_2_55_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_2_55_View()
}

// Listing 2-55: Checking multiple conditions per case
#Playground {

    var age = 6
    var message = "You go to "

    switch age {
    case 2, 3, 4:
        message += "Day Care"
    case 5, 6, 7, 8, 9, 10, 11:
        message += "Elementary School"  // "You go to Elementary School"
    case 12, 13, 14, 15, 16, 17:
        message += "High School"
    case 18, 19, 20, 21:
        message += "College"
    default:
        message += "Work"
    }

    // Same logic, but each case is written as a range
    var rangeMessage = "You go to "

    switch age {
    case 2...4:
        rangeMessage += "Day Care"
    case 5...11:
        rangeMessage += "Elementary School"  // "You go to Elementary School"
    case 12...17:
        rangeMessage += "High School"
    case 18...21:
        rangeMessage += "College"
    default:
        rangeMessage += "Work"
    }

}
