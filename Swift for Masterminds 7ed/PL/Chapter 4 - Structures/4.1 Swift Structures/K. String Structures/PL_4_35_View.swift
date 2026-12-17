//
//  PL_4_35_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 9/25/26.
//

import Playgrounds
import SwiftUI

struct PL_4_35_View: View {
    var body: some View {
        Text( /*@START_MENU_TOKEN@*/"Hello, World!" /*@END_MENU_TOKEN@*/)
    }
}

#Preview {
    PL_4_35_View()
}

// Listing 4-35: Processing the characters of a string
#Playground {

    let text = "Hello World"

    if let first = text.first {
        print("First character is \(first)")  // "First character is H"
    }

    func StringViews() {

        let name = "Keith Boruff"
        let firstSpace = name.firstIndex(of: " ") ?? name.endIndex
        let firstName = name[..<firstSpace]
        print(firstName)
        print(Array(name.utf8[..<firstSpace]))
    }

    let asterisks = String(repeating: "*", count: 10)
}
