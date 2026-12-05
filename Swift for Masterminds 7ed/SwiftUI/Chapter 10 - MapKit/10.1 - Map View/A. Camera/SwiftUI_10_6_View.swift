//
//  SwiftUI_10_6_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/1/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-6: Showing the current latitude and longitude
struct SwiftUI_10_6_View: View {

    @State private var mapData = MapData()

    var body: some View {

        Map(position: $mapData.cameraPos)
            .safeAreaInset(edge: .bottom) {
                HStack {
                    if let region = mapData.cameraPos.region {
                        Text(String(region.center.latitude))
                        Text(String(region.center.longitude))
                    }
                }
                .padding([.top, .bottom])
                .frame(
                    minWidth: 0,
                    maxWidth: .infinity
                )
                .background(.white)
            }
            .onMapCameraChange { context in
                mapData.cameraPos = .region(context.region)
            }
    }
}

#Preview {
    SwiftUI_10_6_View()
}
