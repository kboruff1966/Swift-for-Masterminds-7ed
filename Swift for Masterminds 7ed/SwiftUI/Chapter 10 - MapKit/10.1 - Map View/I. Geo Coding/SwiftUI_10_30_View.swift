//
//  SwiftUI_10_30_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/10/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-30: Allowing the user to find an address on the map
struct SwiftUI_10_30_View: View {

    @State private var appData = MapData()
    @State private var address = ""

    var body: some View {
        ZStack {
            Map(position: $appData.cameraPos)
            VStack {
                HStack {
                    TextField("Enter an address", text: $address)
                        .textFieldStyle(.roundedBorder)
                    Button("Find") {
                        Task {
                            await appData.findLocation(address: address)
                        }
                    }
                    .buttonStyle(.glassProminent)
                }
                .padding()
                .glassEffect(.regular)
                
                Spacer()
            }
            .padding()
        }
    }

}

#Preview {
    SwiftUI_10_30_View()
}
