//
//  SwiftUI_10_13_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/3/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-13: Drawing a line
struct SwiftUI_10_13_View: View {

    @State private var mapData = MapData()

    let coordinatesApple = CLLocationCoordinate2D(
        latitude: 40.7637825011971,
        longitude: -73.9731328627541
    )

    let coordinatesTower = CLLocationCoordinate2D(
        latitude: 40.76260429912616,
        longitude: -73.97378658614556
    )

    var body: some View {
        Map(position: $mapData.cameraPos) {
            MapPolyline(coordinates: [coordinatesApple, coordinatesTower])
                .stroke(.red, lineWidth: 5)
        }
    }
}

#Preview {
    SwiftUI_10_13_View()
}
