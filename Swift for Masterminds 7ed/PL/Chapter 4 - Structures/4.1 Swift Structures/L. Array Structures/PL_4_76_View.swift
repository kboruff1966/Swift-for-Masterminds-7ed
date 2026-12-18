//
//  PL_4_76_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_76_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_76_View()
}

// Listing 4-76: Getting the index of a specific value
#Playground {

    let ages = [32, 540, 12, 27, 54]
    if let index = ages.firstIndex(of: 540) {
        print("The value is at the position \(index)")  // "The value is at the position 1"
    }
}
