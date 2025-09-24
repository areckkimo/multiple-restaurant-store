import Foundation

@MainActor
final class MenuViewModel: ObservableObject {
    @Published private(set) var items: [MenuItem] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let dataService: RestaurantDataProviding

    init(dataService: RestaurantDataProviding = LocalDataService()) {
        self.dataService = dataService
    }

    func loadMenu(forceReload: Bool = false) async {
        if !forceReload && !items.isEmpty { return }

        isLoading = true
        errorMessage = nil

        do {
            items = try await dataService.fetchMenu()
        } catch {
            errorMessage = error.localizedDescription
            items = []
        }

        isLoading = false
    }
}
