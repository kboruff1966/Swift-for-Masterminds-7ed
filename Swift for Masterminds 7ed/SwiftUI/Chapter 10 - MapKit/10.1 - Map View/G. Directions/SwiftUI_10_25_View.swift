//
//  SwiftUI_10_25_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/4/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-25: Displaying a route
struct SwiftUI_10_25_View: View {

    @State private var mapData = MapData()

    var body: some View {
        Map(position: $mapData.cameraPos) {
            if let route = mapData.route {
                MapPolyline(route)
                    .stroke(.red, lineWidth: 5)
            }
        }
        .onAppear {
            mapData.calculateRoute()
        }
    }
}

#Preview {
    SwiftUI_10_25_View()
}
