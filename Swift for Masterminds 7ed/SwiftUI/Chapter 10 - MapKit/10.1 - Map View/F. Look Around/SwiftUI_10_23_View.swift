//
//  SwiftUI_10_23_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/4/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-23: Presenting the Look Around sheet
struct SwiftUI_10_23_View: View {

    @State private var mapData = MapData(coordinates: MapData.work)

    var body: some View {
        Map(position: $mapData.cameraPos)
            .safeAreaInset(edge: .bottom) {
                Button("Show Street") {
                    mapData.lookAround()
                }
                .buttonStyle(.borderedProminent)
            }
            .lookAroundViewer(
                isPresented: $mapData.openView,
                initialScene: mapData.lookScene
            )
    }
}

#Preview {
    SwiftUI_10_23_View()
}
