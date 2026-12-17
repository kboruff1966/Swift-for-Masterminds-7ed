//
//  PL_4_31_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/17/26.
//

import Playgrounds
import SwiftUI

struct PL_4_31_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_31_View()
}

// Listing 4-31: Inverting a range
#Playground {

    let message = (0..<10)
        .reversed()
        .map(\.description)
        .joined(separator: " ")

    print(message)
}
