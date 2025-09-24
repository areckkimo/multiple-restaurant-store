import XCTest
@testable import RestaurantA

final class MenuDecodingTests: XCTestCase {
    func testMenuDecodesFromSampleJSON() throws {
        let json = """
        {
          "menu": [
            {
              "id": "item_001",
              "name": "Margherita Pizza",
              "price": 12.99,
              "rating": 4.6,
              "image_url": "https://example.com/margherita.jpg"
            }
          ]
        }
        """.data(using: .utf8)!

        let response = try JSONDecoder().decode(MenuResponse.self, from: json)
        XCTAssertEqual(response.menu.count, 1)

        let item = try XCTUnwrap(response.menu.first)
        XCTAssertEqual(item.id, "item_001")
        XCTAssertEqual(item.name, "Margherita Pizza")
        XCTAssertEqual(item.price, 12.99)
        XCTAssertEqual(item.rating, 4.6)
        XCTAssertEqual(item.imageURL.absoluteString, "https://example.com/margherita.jpg")
    }
}
