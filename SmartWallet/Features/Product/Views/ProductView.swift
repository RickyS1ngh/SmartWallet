//
//  ProductView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/26/26.
//

import SwiftUI

struct ProductView: View {
    let product: ProductModel
    var body: some View {
        VStack {
            AppHeaderView()
            ScrollView(showsIndicators: false) {
                VStack {
                    Spacer().frame(height: 50)
                    Image(product.image).resizable()
                        .frame(width: 300, height: 200)
                    Spacer()
                        .frame(height: 50)
                    Text("\(product.name)")
                        .font(.headline)
                        .padding()
                    HStack {
                        Text("SKU: \(product.sku)")
                            .font(.footnote)
                        Spacer().frame(width: 275)

                    }
                    Spacer()
                        .frame(height: 30)
                    Text("Product Description")
                        .font(.title).bold()
                    Text(product.description).font(.subheadline).padding()

                    Text("Compare Prices")
                        .font(.title).bold()
                    Button(
                        action: {},
                        label: {
                            Text("View Price at Apple")

                                .font(.title3)
                                .foregroundStyle(.white)

                                .foregroundStyle(.white)

                                .frame(width: 350, height: 50)

                                .background(
                                    LinearGradient(
                                        colors: [Color.blue, Color.indigo],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                        }

                    ).clipShape(Capsule())

                    Spacer().frame(height: 10)
                    Button(
                        action: {},
                        label: {
                            Text("View Price at Best Buy")
                                .font(.title3)
                                .foregroundStyle(.white)

                                .frame(width: 350, height: 50)
                                .background(
                                    LinearGradient(
                                        colors: [Color.blue, Color.indigo],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )

                        }
                    ).clipShape(Capsule())

                }
            }
        }
    }
}

#Preview {
    ProductView(
        product: ProductModel(
            sku: "6397846",
            name:
                "Apple - MacBook Air 13-inch Laptop - M5 chip with 10-core CPU and 8-core GPU - 16GB Memory - 512GB SSD - Midnight",
            description:
                "MacBook Air with the M5 chip brings blazing speed and powerful AI capabilities into an incredibly portable design. With Apple Intelligence, up to 18 hours of battery life, and fast SSD storage starting with 512GB, you can work, create, and play anywhere life takes you.",
            price: 1049.00,
            image: "macbook_air_m5",
            store: "Amazon"
        ),
    )
}
