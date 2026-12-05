//
//  SwiftUI_10_5_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-5: Zooming in on a region of the map
struct SwiftUI_10_5_View: View {

    @State private var mapData = MapData(coordinates: MapData.home)

    var body: some View {
        Map(position: $mapData.cameraPos)
    }
}

#Preview {
    SwiftUI_10_5_View()

}
