//
//  File.swift
//  cafelists
//
//  Created by DIEGO CHAVEZ on 10/9/25.
//

import Foundation
import SwiftData

@Model
class Ingredient: Identifiable {
    var name: String
    var indCalories: Int
    //var id = UUID()
    var price: Double
    var isOn: Bool

    init(name: String, indCalories: Int, price: Double) {
        self.name = name
        self.indCalories = indCalories
        self.price = price
        isOn = true
    }

    func change(bl: Bool) {

    }
}
