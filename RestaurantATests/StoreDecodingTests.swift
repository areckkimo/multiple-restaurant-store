import XCTest
@testable import RestaurantA

final class StoreDecodingTests: XCTestCase {
    func testStoreDecodesFromSampleJSON() throws {
        let json = """
        {
          "store": {
            "id": "store_001",
            "name": "Bella Italia",
            "address": "123 Main Street",
            "opening_hours": "Daily",
            "cuisine": "Italian",
            "serves": ["Lunch"],
            "price_range": "$$",
            "description": "Test description",
            "map": {
              "latitude": 1.0,
              "longitude": 2.0,
              "provider": "Apple Maps"
            },
            "picture_url": "https://example.com/store.jpg"
          }
        }
        """.data(using: .utf8)!

        let response = try JSONDecoder().decode(StoreResponse.self, from: json)
        let store = response.store
        XCTAssertEqual(store.id, "store_001")
        XCTAssertEqual(store.name, "Bella Italia")
        XCTAssertEqual(store.address, "123 Main Street")
        XCTAssertEqual(store.openingHours, "Daily")
        XCTAssertEqual(store.cuisine, "Italian")
        XCTAssertEqual(store.serves, ["Lunch"])
        XCTAssertEqual(store.priceRange, "$$")
        XCTAssertEqual(store.description, "Test description")
        XCTAssertEqual(store.map.latitude, 1.0)
        XCTAssertEqual(store.map.longitude, 2.0)
        XCTAssertEqual(store.pictureURL.absoluteString, "https://example.com/store.jpg")
    }
}
