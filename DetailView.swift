//
//  SwiftUIView.swift
//  cafelists
//
//  Created by DIEGO CHAVEZ on 10/9/25.
//

import SwiftUI
import SwiftData

struct DetailView: View {
    @Binding var food: Item
    @State var am: Int = 0
    @State var a: [Bool] = [true]
    @Binding var cart: [Item]
    @State var hmm = false
    @State var abc = 0
    @State var huh: Angle = .zero
    @State var b = 0
    @Environment(\.modelContext) var context
    @Query var qItems: [Item]
    var body: some View {
        VStack {
            
            Text(food.name)
                .font(.title)
            Text("$\(food.price, specifier: "%.2f")")
                .font(.caption)
            Text(stuff())
                .font(.caption2)
            Image(food.icon)
                .resizable()
                .rotationEffect(huh)
            HStack {
                
                Button("Add one to cart") {
                    am += 1
                    
                        withAnimation(.spring(duration: 2)){
                            huh = huh + .degrees(360)
                        }
                   
                    
                    
                    cart.append(food)
                    check()
                    context.insert(food)
                    try? context.save()
                    
                    /*if hmm{
                        food.setAm(am: am)
                        cart.append(food)
                        cart[checkCart()].setAm(am: cart[checkCart()].amount - abc)
                        abc = am
                        print(cart[checkCart()].amount)
                    }
                    hmm = false*/

                }
                
                //Text("\(am)")
            }

            List {
                Section {
                    ForEach(0..<food.ingredients.count) { i in
                        Toggle(food.ingredients[i].name, isOn: $food.ingredients[i].isOn)
                            .background()
                            /*.onChange(of: food.ingredients[i].isOn) { i in
                                hmm = true
                                print("true")
                            }*/
                    }
                    
                    //.onDelete(perform: removeIng)
                }
            }

        }
        .onDisappear(){
            food.setAm(am: am)
            print("\(food.amount)")
        }

    }
    func stuff() -> String {
        var strig = ""
        let int = food.ingredients.count
        for i in 0..<int - 1 {
            strig += food.ingredients[i].name + ", "
        }
        return strig + food.ingredients[food.ingredients.count - 1].name
    }
    
    func noIng() -> Bool{
        var count = 0
        for i in 0..<food.ingredients.count {
            
            if food.ingredients[i].isOn{
                count += 1
            }
            
        }
        if count == 0{
            return true
        }else{
            return false
        }
    }
    func checkCart()-> Int{
        for i in 0..<cart.count{
            if cart[i].name == food.name && cart[i].amount == food.amount{
                return i
            }
        }
        return 0
    }
    func check(){
        if b == 0 {
            print("\(cart[0].name)")
        }else{
            print(cart[1].name)
        }
        b+=1
    }
}

#Preview {
    DetailView(food: .constant(Item(name: "", price: 0.0, icon: "")), cart: .constant([Item(name: "", price: 0.0, icon: "")]))
}
