//
//  HomeProductListView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/24/26.
//

import SwiftUI

struct ProductsListView: View {
    @State var products : [ProductModel]
    var body: some View {
        List(products, id: \.id) { product in
            ProductCellView(product: product)
        }.contentMargins(.all, 0 )
    }
}

#Preview {
    ProductsListView(products: productsList)
}
