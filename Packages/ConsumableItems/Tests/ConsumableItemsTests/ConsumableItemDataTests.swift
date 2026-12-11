//
//  ConsumableItemDataTests.swift
//  ConsumableItems
//

import Testing
@testable import ConsumableItems

@MainActor
struct ConsumableItemDataTests {

    let items = ConsumableItemData.shared.listOfItems

    @Test func initializerStoresValues() {
        let item = ConsumableItem(name: "Tea", category: .beverages, calories: 1, included: true)

        #expect(item.name == "Tea")
        #expect(item.category == .beverages)
        #expect(item.calories == 1)
        #expect(item.included)
    }

    @Test func itemsHaveUniqueIDs() {
        let ids = Set(items.map(\.id))
        #expect(ids.count == items.count)
    }

    @Test func noItemsStartIncluded() {
        #expect(items.allSatisfy { !$0.included })
    }

    @Test(arguments: [Category.dairy, .baked, .beverages])
    func everyCategoryHasItems(category: Category) {
        #expect(items.contains { $0.category == category })
    }

    @Test func categoryRawValues() {
        #expect(Category.dairy.rawValue == "Dairy")
        #expect(Category.baked.rawValue == "Baked")
        #expect(Category.beverages.rawValue == "Beverages")
    }
}
