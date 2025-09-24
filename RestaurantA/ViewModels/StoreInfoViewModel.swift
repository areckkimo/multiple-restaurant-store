import Foundation

@MainActor
final class StoreInfoViewModel: ObservableObject {
    @Published private(set) var store: StoreInfo?
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let dataService: RestaurantDataProviding

    init(dataService: RestaurantDataProviding = LocalDataService()) {
        self.dataService = dataService
    }

    func loadStore(forceReload: Bool = false) async {
        if !forceReload && store != nil { return }

        isLoading = true
        errorMessage = nil

        do {
            store = try await dataService.fetchStore()
        } catch {
            errorMessage = error.localizedDescription
            store = nil
        }

        isLoading = false
    }
}
