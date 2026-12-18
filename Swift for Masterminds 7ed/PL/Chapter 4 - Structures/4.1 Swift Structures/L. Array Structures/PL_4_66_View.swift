//
//  PL_4_66_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/18/26.
//

import Playgrounds
import SwiftUI

struct PL_4_66_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_66_View()
}

// Listing 4-66: Converting the elements of an array into strings
#Playground {

    let list = [1, 2, 3, 4, 5]
    let listtext = list.map { String($0) }
    print(listtext)  // "["1", "2", "3", "4", "5"]"
}
