//
//  MapDataTests.swift
//  Maps
//

import MapKit
import Testing
@testable import Maps

// Only the initializer is tested here; the search, routing, and geocoding
// methods depend on network and location services.
@MainActor
struct MapDataTests {

    @Test func defaultsToNewYork() throws {
        let mapData = MapData()
        let region = try #require(mapData.cameraPos.region)

        #expect(region.center.latitude == MapData.newYork.latitude)
        #expect(region.center.longitude == MapData.newYork.longitude)
    }

    @Test func usesCustomCoordinates() throws {
        let mapData = MapData(coordinates: MapData.detroit)
        let region = try #require(mapData.cameraPos.region)

        #expect(region.center.latitude == MapData.detroit.latitude)
        #expect(region.center.longitude == MapData.detroit.longitude)
    }

    @Test func startsWithEmptyState() {
        let mapData = MapData()

        #expect(!mapData.isAuthorized)
        #expect(!mapData.openView)
        #expect(mapData.route == nil)
        #expect(mapData.listLocations.isEmpty)
    }
}
