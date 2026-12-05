//
//  SwiftUI_10_22_View.swift
//  Swift for Masterminds 7ed
//
//  Created by Keith Boruff on 12/4/26.
//

import MapKit
import MyLibrary
import SwiftUI

// Listing 10-22: Creating a Look Around preview
struct SwiftUI_10_22_View: View {

    @State private var mapData = MapData()

    var body: some View {
        Map(position: $mapData.cameraPos)
            .safeAreaInset(edge: .bottom) {
                if mapData.openView {
                    VStack {
                        LookAroundPreview(initialScene: mapData.lookScene)
                            .frame(height: 200)
                            .padding()
                        Button("Hide Street") {
                            mapData.openView = false
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    Button("Show Street") {
                        mapData.lookAround()
                    }
                    .buttonStyle(.borderedProminent)
                }
            }
    }

}

#Preview {
    SwiftUI_10_22_View()
}
