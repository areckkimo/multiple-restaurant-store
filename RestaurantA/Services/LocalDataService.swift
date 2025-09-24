import Foundation

protocol RestaurantDataProviding {
    func fetchMenu() async throws -> [MenuItem]
    func fetchStore() async throws -> StoreInfo
}

struct LocalDataService: RestaurantDataProviding {
    enum DataServiceError: Error {
        case resourceNotFound(String)
    }

    func fetchMenu() async throws -> [MenuItem] {
        try await load(resourceName: "menu", as: MenuResponse.self).menu
    }

    func fetchStore() async throws -> StoreInfo {
        try await load(resourceName: "store", as: StoreResponse.self).store
    }

    private func load<T: Decodable>(resourceName: String, as type: T.Type) async throws -> T {
        try await Task.detached(priority: .userInitiated) {
            guard let url = Bundle.main.url(forResource: resourceName, withExtension: "json") else {
                throw DataServiceError.resourceNotFound(resourceName)
            }

            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .useDefaultKeys
            return try decoder.decode(T.self, from: data)
        }.value
    }
}
