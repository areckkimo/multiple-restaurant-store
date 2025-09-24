import SwiftUI
import MapKit

struct StoreInfoView: View {
    @StateObject private var viewModel = StoreInfoViewModel()
    @State private var mapRegion = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
    )

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.store == nil {
                    ProgressView("Loading store details…")
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let message = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text("We couldn't load the store info.")
                            .font(.headline)
                        Text(message)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Button("Retry") {
                            Task { await viewModel.loadStore(forceReload: true) }
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .multilineTextAlignment(.center)
                    .padding()
                } else if let store = viewModel.store {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 24) {
                            HeaderImage(url: store.pictureURL)

                            VStack(alignment: .leading, spacing: 12) {
                                Text(store.name)
                                    .font(.title2).bold()
                                Link(destination: store.mapURL) {
                                    Label(store.address, systemImage: "mappin.and.ellipse")
                                }
                                .foregroundStyle(.tint)
                            }

                            InfoGrid(store: store)

                            Text(store.description)
                                .font(.body)
                                .foregroundStyle(.primary)

                            VStack(alignment: .leading, spacing: 12) {
                                Text("Location")
                                    .font(.headline)
                                Map(coordinateRegion: $mapRegion, annotationItems: [store]) { item in
                                    MapMarker(coordinate: item.coordinate)
                                }
                                .frame(height: 220)
                                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                            }
                        }
                        .padding(24)
                    }
                    .background(Color(.systemGroupedBackground).ignoresSafeArea())
                }
            }
            .navigationTitle("Store")
            .navigationBarTitleDisplayMode(.inline)
        }
        .task {
            await viewModel.loadStore()
        }
        .onChange(of: viewModel.store) { store in
            guard let store else { return }
            mapRegion = MKCoordinateRegion(center: store.coordinate, span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01))
        }
    }
}

private struct HeaderImage: View {
    let url: URL

    var body: some View {
        AsyncImage(url: url) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .tint(.secondary)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFill()
            case .failure:
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 64, height: 64)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color(.secondarySystemBackground))
            @unknown default:
                EmptyView()
            }
        }
        .frame(height: 240)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .strokeBorder(.thinMaterial, lineWidth: 0.5)
        )
        .shadow(color: Color.black.opacity(0.1), radius: 12, x: 0, y: 8)
    }
}

private struct InfoGrid: View {
    let store: StoreInfo

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(alignment: .top, spacing: 16) {
                InfoColumn(title: "Opening Hours", value: store.openingHours)
                InfoColumn(title: "Cuisine", value: store.cuisine)
            }
            HStack(alignment: .top, spacing: 16) {
                InfoColumn(title: "Serves", value: store.serves.joined(separator: ", "))
                InfoColumn(title: "Price", value: store.priceRange)
            }
        }
    }
}

private struct InfoColumn: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.subheadline)
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private extension StoreInfo {
    var mapURL: URL {
        let formatted = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? address
        return URL(string: "http://maps.apple.com/?q=\(formatted)&ll=\(coordinate.latitude),\(coordinate.longitude)") ?? URL(string: "http://maps.apple.com/")!
    }
}

#Preview {
    StoreInfoView()
}
