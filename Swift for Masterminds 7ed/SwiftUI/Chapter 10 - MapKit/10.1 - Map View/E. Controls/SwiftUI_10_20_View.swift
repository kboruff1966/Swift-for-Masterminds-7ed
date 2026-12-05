//
//  SwiftUI_10_20_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/4/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-20: Creating custom controls
struct SwiftUI_10_20_View: View {

    @State private var mapData = MapData()
    @Namespace var mapSpace

    var body: some View {
        Map(position: $mapData.cameraPos, scope: mapSpace)
            .mapControlVisibility(.hidden)
            .safeAreaInset(edge: .top) {
                HStack {
                    MapPitchToggle(scope: mapSpace)
                        .padding(5)
                        .background {
                            Circle()
                                .fill(.thinMaterial)
                                .stroke(.red, lineWidth: 3)
                        }
                }
                .padding()
                .frame(minWidth: 0, maxWidth: .infinity)
            }
            .mapScope(mapSpace)
    }
}

#Preview {
    SwiftUI_10_20_View()
}
