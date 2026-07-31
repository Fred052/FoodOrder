//
//  CartManagar.swift
//  FoodOrder
//
//  Created by Ferid Suleymanzade on 24.07.26.
//

import Foundation

final class CartManagar {
    static let shared = CartManagar()
    private init() {}
    private(set) var items: [CartItem] = []
    
    
    //Urun ekleme
    func add(_ food: FoodType) {
        if let index  = items.firstIndex(where: {$0.food.name == food.name}){
            items[index].quantity += 1
        }else {
            let newItem = CartItem(food: food, quantity: 1)
            items.append(newItem)
        }
    }
    
    //Urun artirma
    func increaseQuantity(at index: Int) {
        guard items.indices.contains(index) else { return }
        items[index].quantity += 1
    }
    
    
    //Urun azaltma
    func decreaseQuantity(at index: Int) {
        guard items.indices.contains(index) else { return }
        
        if items[index].quantity > 1 {
            items[index].quantity -= 1
        } else {
            items.remove(at: index)
        }
    }
    
    //Urun silme
    func removeItem(at index: Int) {
        guard items.indices.contains(index) else { return }
        items.remove(at: index)
    }
    
    var totalPrice: Double {
        items.reduce(0) { total, item in
            total + (Double(item.food.price) * Double(item.quantity))
        }
    }
}
