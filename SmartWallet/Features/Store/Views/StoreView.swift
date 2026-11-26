//
//  StoreView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/26/26.
//

import SwiftUI

struct StoreView: View {
    let storeName: String
    @State var products: [ProductModel]
    var body: some View {
        AppHeaderView()
        Text("\(storeName) Products")
            .font(.title)
            .bold()
        ProductsListView(products: products)
        
    }
}

#Preview {
    StoreView(storeName: "Amazon", products: productsList)
}
