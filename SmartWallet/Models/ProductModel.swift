//
//  Product.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/24/26.
//

import Foundation


class ProductModel{
    let id = UUID()
    let sku: String
    let name: String
    let description: String
    var price: Double
    let image: String
    let store: String
    
    init(sku: String, name: String, description: String, price: Double, image: String, store: String) {
        self.sku = sku
        self.name = name
        self.description = description
        self.price = price
        self.image = image
        self.store = store
    }
  
}
