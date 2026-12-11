//
//  ApplicationDataTests.swift
//  MyLibrary
//

import SwiftUI
import Testing
@testable import MyLibrary

struct LayoutModeTests {

    @Test func regularSizeClassIsLarge() {
        #expect(LayoutMode(horizontalSizeClass: .regular) == .large)
    }

    // Parameterized test: runs once for each argument.
    @Test(arguments: [UserInterfaceSizeClass.compact, nil])
    func otherSizeClassesAreSmall(sizeClass: UserInterfaceSizeClass?) {
        #expect(LayoutMode(horizontalSizeClass: sizeClass) == .small)
    }
}

// ApplicationData is a shared singleton, so these tests run one at a time
// and each one sets the state it depends on rather than assuming a default.
@MainActor
@Suite(.serialized)
struct ApplicationDataTests {

    let data = ApplicationData.shared

    @Test func landscapeShowsAllColumns() {
        data.updateGeometry(size: CGSize(width: 800, height: 400))

        #expect(data.isLandscape)
        #expect(data.columnVisibility == .all)
    }

    @Test func portraitShowsDetailOnly() {
        data.updateGeometry(size: CGSize(width: 400, height: 800))

        #expect(!data.isLandscape)
        #expect(data.columnVisibility == .detailOnly)
    }

    @Test func updateSizeClassChangesMode() {
        data.update(horizontalSizeClass: .regular)
        #expect(data.mode == .large)

        data.update(horizontalSizeClass: .compact)
        #expect(data.mode == .small)
    }

    @Test func foodListIsSorted() {
        #expect(data.foodList == data.foodList.sorted())
    }
}
