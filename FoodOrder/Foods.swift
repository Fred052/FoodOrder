//
//  Foods.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 18.07.26.
//

import Foundation

struct Foods: Codable {
    let menu: String
    let image: String
    let foodTypes: [FoodType]
}

struct FoodType: Codable {
    let name: String
    let image: String
    let price: Int
    
}
