import SwiftUI
import SwiftData

struct ContentView: View {
    @State var foodItems = [Item(name: "Coffee", price: 2.99, icon: "coffee"), Item(name: "Bagel", price: 4.49, icon: "bagel"), Item(name: "Water", price: 0.99, icon: "bottle"), Item(name: "Burger", price: 8.99, icon: "burger"), Item(name: "Pizza", price: 3.49, icon: "pizza")]
    //@State var foodItems: [Item]
    @State var cart: [Item] = []
    //@State var icons: [Image] = [Image("coffee"), Image("bagel"), Image("bottle"), Image("burger"), Image("pizza"),]
    var body: some View {
        NavigationView {
            VStack {
                //stuff
                List {
                    Text("Cafe Menu")
                    Section {
                        ForEach(foodItems) { str in
                            HStack {
                                HStack {
                                    ZStack {
                                        HStack {
                                            Capsule()
                                                .frame(width: 100, height: 30)
                                            Spacer()
                                        }
                                        NavigationLink(str.name, destination: DetailView(food: .constant(str), cart: $cart))
                                        .foregroundStyle(.white)
                                        
                                    }
                                }
                                //Spacer()
                                Text("$\(str.price, specifier: "%.2f")")
                                Image(str.icon)
                                    .resizable()
                                    .frame(width: 120, height: 100)
                                    
                            }
                        }
                    }
                }
                NavigationLink("Go to Check Out", destination: CartView(foodItems: $foodItems, cart: $cart)
                )
                Spacer()
                    .frame(width: 1, height: 50)
            }
        }
        .onAppear {
            add(
                ingList: [
                    "Ice", "Milk", "Syrup", "Whipped Cream", "Caramel Drizzle",
                ],
                calList: [0, 75, 100, 50, 50],
                index: 0
            )
            add(
                ingList: [
                    "Garlic and Herb Cream Cheese", "Honey Mustard",
                    "Smoked Turkey", "Bacon", "Fried Egg", "Sharp Chedder",
                    "Swiss Cheese", "Spinich Leaves", "Tomato", "Avocado",
                ],
                calList: [100, 20, 70, 40, 90, 110, 100, 5, 10, 90],
                index: 1
            )
            add(ingList: ["No toppings, only toggle"], calList: [0], index: 2)
            add(
                ingList: [
                    "American Cheese", "Lettuce", "Tomato", "Onions", "Pickles",
                    "Mustard", "Ketchup",
                ],
                calList: [60, 5, 10, 10, 5, 5, 20],
                index: 3
            )
            add(
                ingList: [
                    "Mozzerella", "Pepperoni", "Italian Sausage", "Bacon",
                    "Ham", "Ground Beef", "Green Bell Peppers", "Mushrooms",
                    "Black Olives", "Spinach", "Jalapeños", "Tomato Slices",
                    "Pineapple",
                ],
                calList: [
                    330, 180, 200, 120, 60, 150, 15, 10, 25, 10, 15, 20, 3,
                ],
                index: 4
            )
            thung()
        }
    }
    func add(ingList: [String], calList: [Int], index: Int) {
        for i in 0..<ingList.count {
            foodItems[index].addIng(
                ing: Ingredient(
                    name: ingList[i],
                    indCalories: calList[i],
                    price: 0.0
                )
            )
        }
    }
    func thung() {
        //foodItems = foodItem.foodItem
    }
}
