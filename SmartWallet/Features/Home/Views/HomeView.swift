//
//  HomeView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/18/26.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        VStack {
            AppHeaderView()
            HomeStoresView()
            ProductsListView(products: productsList)

        }
    }
}

#Preview {
    HomeView()
}
