//
//  HomeStoresView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/18/26.
//

import SwiftUI

struct HomeStoresView: View {
    var body: some View {
        VStack {
            Text("Shop by Store")
                .font(.headline)
                .bold()
        }
        HStack {
            NavigationLink(
                destination: StoreView(
                    storeName: "Apple",
                    products: productsList.filter { product in
                        product.store == "Apple"

                    }
                )
            ) {
                Image("Apple_logo")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
            }
            NavigationLink(
                destination: StoreView(
                    storeName: "Target",
                    products: productsList.filter { product in
                        product.store == "Target"

                    }
                )
            ) {
                Image("Target_logo")
                    .resizable()
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())
            }
            NavigationLink(
                destination: StoreView(
                    storeName: "Best Buy",
                    products: productsList.filter { product in
                        product.store == "Best Buy"

                    }
                )
            ) {
                Image("Best_Buy_logo")
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 40, height: 40)
            }
            NavigationLink(
                destination: StoreView(
                    storeName: "Amazon",
                    products: productsList.filter { product in
                        product.store == "Amazon"

                    }
                )
            ) {
                Image("Amazon_logo")
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 40, height: 40)
            }
            NavigationLink(
                destination: StoreView(
                    storeName: "Ebay",
                    products: productsList.filter { product in
                        product.store == "Ebay"

                    }
                )
            ) {
                Image("Ebay_logo")
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 40, height: 40)
            }
            NavigationLink(
                destination: StoreView(
                    storeName: "Walmart",
                    products: productsList.filter { product in
                        product.store == "Walmart"

                    }
                )
            ) {
                Image("Walmart_logo")
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 40, height: 40)

            }
        }
    }
}

#Preview {
    HomeStoresView()
}
