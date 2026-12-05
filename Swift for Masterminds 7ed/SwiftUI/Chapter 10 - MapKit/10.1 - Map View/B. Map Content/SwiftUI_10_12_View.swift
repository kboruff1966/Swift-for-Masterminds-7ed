//
//  SwiftUI_10_12_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-12: Drawing a circle over the labels
struct SwiftUI_10_12_View: View {

    @State private var mapData = MapData()

    let coordinatesApple = CLLocationCoordinate2D(
        latitude: 40.7637825011971,
        longitude: -73.9731328627541
    )

    var body: some View {

        Map(position: $mapData.cameraPos) {
            MapCircle(center: coordinatesApple, radius: 100)
                .foregroundStyle(.blue)
                .mapOverlayLevel(level: .aboveLabels)
        }
    }
}

#Preview {
    SwiftUI_10_12_View()
}
