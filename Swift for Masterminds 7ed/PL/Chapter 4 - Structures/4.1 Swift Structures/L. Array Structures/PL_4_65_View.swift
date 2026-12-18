//
//  PL_4_65_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import SwiftUI
import Playgrounds

struct PL_4_65_View: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_65_View()
}

// Listing 4-65: Mapping an array
#Playground {
    
    let list = [2, 4, 8, 16]
    let half = list.map { $0 / 2 }
    print(half)  // "[1, 2, 4, 8]"
}
