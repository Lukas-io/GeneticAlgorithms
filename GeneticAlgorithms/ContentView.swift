import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            StagesView()
                .tabItem {
                    Label("Stages", systemImage: "list.number")
                }

            SelectionTypesView()
                .tabItem {
                    Label("Selection", systemImage: "hand.point.up.fill")
                }

            BonusConceptsView()
                .tabItem {
                    Label("More Info", systemImage: "lightbulb.fill")
                }
        }
        .tint(.blue)
    }
}

#Preview {
    ContentView()
}
