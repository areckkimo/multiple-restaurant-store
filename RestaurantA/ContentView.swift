import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            MenuListView()
                .tabItem {
                    Label("Menu", systemImage: "list.bullet.rectangle")
                }

            StoreInfoView()
                .tabItem {
                    Label("Store", systemImage: "building.2")
                }
        }
    }
}

#Preview {
    ContentView()
}
