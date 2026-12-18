//
//  PL_4_67_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_67_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_67_View()
}

// Listing 4-67: Using a structure initializer with the map() method
#Playground {

    let list = [1, 2, 3, 4, 5]
    let listtext = list.map(String.init)
    print(listtext)  // "["1", "2", "3", "4", "5"]"
}
