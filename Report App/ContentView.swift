import SwiftUI

struct ContentView: View {

    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }

            Text("Account")
                .tabItem {
                    Image(systemName: "doc.text")
                    Text("Account")
                }

            Text("Product")
                .tabItem {
                    Image(systemName: "cart")
                    Text("Product")
                }

            Text("Receivable")
                .tabItem {
                    Image(systemName: "hourglass")
                    Text("Receivable")
                }

            Text("More")
                .tabItem {
                    Image(systemName: "square.grid.2x2")
                    Text("More")
                }
        }
        .accentColor(.red)
    }
}

