import Foundation
import CoreLocation

struct StoreResponse: Decodable {
    let store: StoreInfo
}

struct StoreInfo: Decodable, Identifiable, Equatable {
    struct MapInfo: Decodable, Equatable {
        let latitude: Double
        let longitude: Double
        let provider: String
    }

    let id: String
    let name: String
    let address: String
    let openingHours: String
    let cuisine: String
    let serves: [String]
    let priceRange: String
    let description: String
    let map: MapInfo
    let pictureURL: URL

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: map.latitude, longitude: map.longitude)
    }

    private enum CodingKeys: String, CodingKey {
        case id
        case name
        case address
        case openingHours = "opening_hours"
        case cuisine
        case serves
        case priceRange = "price_range"
        case description
        case map
        case pictureURL = "picture_url"
    }
}
