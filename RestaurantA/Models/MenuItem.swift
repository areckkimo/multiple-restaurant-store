import Foundation

struct MenuResponse: Decodable {
    let menu: [MenuItem]
}

struct MenuItem: Decodable, Identifiable, Equatable {
    let id: String
    let name: String
    let price: Double
    let rating: Double
    let imageURL: URL

    private enum CodingKeys: String, CodingKey {
        case id
        case name
        case price
        case rating
        case imageURL = "image_url"
    }
}
