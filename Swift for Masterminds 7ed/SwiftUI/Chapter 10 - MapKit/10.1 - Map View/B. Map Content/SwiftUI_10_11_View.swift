//
//  SwiftUI_10_11_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-11: Displaying annotations
struct SwiftUI_10_11_View: View {

    @State private var mapData = MapData()

//    let coordinatesApple = CLLocationCoordinate2D(
//        latitude: 40.7637825011971,
//        longitude: -73.9731328627541
//    )

    var body: some View {
        
        Map(position: $mapData.cameraPos) {
            Annotation(
                "Apple Store",
                coordinate: MapData.newYork,
                content: { Image("appstore") }
            )
        }
    }
}

#Preview {
    SwiftUI_10_11_View()
}
