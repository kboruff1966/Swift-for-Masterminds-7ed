//
//  PL_4_68_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_68_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_68_View()
}

// Listing 4-68: Reducing an array
#Playground {

    let list = [2, 4, 8, 16]
    let total = list.reduce(0, +)
    print(total)  // "30"
}
