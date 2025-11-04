//
//  SwiftUIView.swift
//  cafelists
//
//  Created by DIEGO CHAVEZ on 10/10/25.
//

import SwiftUI

struct CartView: View {
    @Binding var foodItems: [Item]
    @State var prices: [Double] = []
    @State var totalPrice = 0.0
    @State var foodsWanted: [String] = []
    @Binding var cart: [Item]
    @State var a = 0
    var body: some View {
        VStack {
            Text("Total Price")
            
            Text("$\(totalPrice, specifier: "%.2f")")
            //Text("\(foodItems[1].amount)")
            List{
                ForEach(0..<cart.count, id: \.self){ i in
                    
                    HStack {
                        VStack {
                            Text(cart[i].name)
                            //Text("Amount: \(foodItems[wht(index:i)].amount)")
                                //.font(.caption)
                            
                        }
                        Text("$\( cart[i].price, specifier: "%.2f")")
                            //.onAppear(){
                                //wht()
                            //}
                    }
                    
                }
                .onDelete(perform: removeIng)
            }
        }
        .onAppear(){
            //addPrices()
            calculate()
        }
    }
    func calculate(){
        totalPrice = 0.0
        for i in 0..<cart.count{
            if !cart.isEmpty {
                totalPrice += cart[wht(index: i)].price
                prices.append(cart[wht(index: i)].price)
            }
        }
        
    }
    func removeIng(at offsets: IndexSet) {
        //foodsWanted.remove(atOffsets: offsets)
        cart.remove(atOffsets: offsets)
    }
    func wht(index: Int)-> Int{
        var b = 0
        for i in 0..<foodItems.count{
            if cart[index].name == foodItems[i].name{
                b = i
            }
        }
        return b
    }
}

#Preview {
    CartView(foodItems: .constant([Item(name: "", price: 0.0, icon: "")]), cart: .constant([Item(name: "", price: 0.0, icon: "")]))
}
