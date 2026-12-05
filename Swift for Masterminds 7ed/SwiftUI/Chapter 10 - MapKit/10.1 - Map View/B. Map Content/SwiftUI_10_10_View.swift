//
//  SwiftUI_10_10_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-10: Adding markers to the map
struct SwiftUI_10_10_View: View {

    @State private var mapData = MapData()

//    let coordinatesApple = CLLocationCoordinate2D(
//        latitude: 40.7637825011971,
//        longitude: -73.9731328627541
//    )
    
    let coordinatesApple = MapData.newYork

    var body: some View {
        Map(position: $mapData.cameraPos) {
            Marker("Apple Store", coordinate: coordinatesApple)
                .tint(.blue)
        }
    }
}

#Preview {
    SwiftUI_10_10_View()
}
