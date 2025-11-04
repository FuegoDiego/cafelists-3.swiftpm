import SwiftUI
import SwiftData

@main
struct MyApp: App {
    /*@StateObject var foodItems = ItemList(foodItem: [Item(name: "Coffee", price: 2.99, icon: "coffee"), Item(name: "Bagel", price: 4.49, icon: "bagel"), Item(name: "Water", price: 0.99, icon: "bottle"), Item(name: "Burger", price: 8.99, icon: "burger"), Item(name: "Pizza", price: 3.49, icon: "pizza")])*/
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Item.self)
        }
    }
}
