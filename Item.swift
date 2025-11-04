//
//  File.swift
//  cafelists
//
//  Created by DIEGO CHAVEZ on 10/9/25.
//

import Foundation
import SwiftData

@Model
class Item: Identifiable{
    var name: String
    var price: Double
    var amount: Int
    var id = UUID()
    var ingredients: [Ingredient] = []
    var icon: String
    
    init(name: String , price: Double, amount: Int) {
        self.name = name
        self.price = price
        self.amount = amount
        icon = ""
    }
    
    init(name: String, price: Double, icon: String){
        self.name = name
        self.price = price
        amount = 0
        self.icon = icon
    }
    
    init(name: String, amount: Int){
        self.name = name
        self.amount = amount
        price = 0.0
        icon = ""
    }
    
    func addIng(ing: Ingredient){
        ingredients.append(ing)
    }
    
    func setAm(am: Int){
        amount += am
    }
    
    func isThereAm()-> Bool{
        if amount != 0 {
            return true
        }else{
            return false
        }
    }
    
    func printIng()->String{
        var str = ""
        for i in 0..<ingredients.count{
            str += ingredients[i].name
        }
        return str
    }
    
    /*func calculate(itm: Item)-> Double{
        for i in 0..<foodItems.count {
            if wantItem == items[i] {
                thing = prices[i]
                var p = 0
                if let a = cart[wantItem] {
                    p = a
                }
                let b: Double = Double(p)
                totalAmount += thing * b
            }
        }
        return 0.0
    }*/
}
