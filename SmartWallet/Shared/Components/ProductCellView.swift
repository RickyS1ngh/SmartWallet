//
//  ProductCellView.swift
//  SmartWallet
//
//  Created by Ricky Singh on 11/24/26.
//

import SwiftUI

struct ProductCellView: View {
    let product: ProductModel
    var body: some View {
        VStack {
            Text("\(product.name)")
                .font(.system(size: 10))
                .fontWeight(.light)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            HStack {
                VStack {
                    Image(product.image)
                        .resizable()
                        .frame(width: 150, height: 100)

                }
                .frame(width: 200, height: 150)
                .background(Color.white)
                .overlay {
                    RoundedRectangle(cornerRadius: 10, )
                        .stroke(Color(UIColor.gray), lineWidth: 0.1)
                }
                Spacer().frame(width: 50)
                VStack {
                    Text("$\(product.price, specifier: "%.2f")")
                        .fontWeight(.bold)

                    Spacer().frame(height: 50)
                    NavigationLink(destination: ProductView(product: product)){
                        Text("See Details")
                            .foregroundStyle(.white)
                            .font(.system(size: 15))
                            .frame(width: 100, height: 30)
                            .background(
                                LinearGradient(
                                    colors: [Color.blue, Color.indigo],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                        }
                


            }

        }
        .frame(maxWidth: .infinity, maxHeight: 250)

    }

}

#Preview {
    ProductCellView(
        product: ProductModel(
            sku: "6646420",
            name: "PlayStation 5 Slim Digital Edition Console– 825GB",
            description:
                "The PS5 Digital Edition unleashes new gaming possibilities that you never anticipated. Experience lightning fast loading with an ultra-high speed SSD, deeper immersion with support for haptic feedback, adaptive triggers, and 3D Audio, and an all-new generation of incredible PlayStation games. PS5 Digital Edition is an all-digital version of the PS5 console with no disc drive. Sign into your account for PlayStation Network and go to PlayStation Store to buy and download games. Lightning Speed: Harness the power of a custom CPU, GPU, and SSD with Integrated I/O that rewrite the rules of what a PlayStation console can do. Stunning Games: Marvel at incredible graphics and experience new PS5 features. Play a back catalog of supported PS4 games. Breathtaking Immersion: Discover a deeper gaming experience with support for haptic feedback, adaptive triggers, and 3D Audio technology. Vertical stand sold separately.*PS5 Digital Edition (CFI-2100 model group – slim). The CFI-2100 models are compatible with PS5 accessories for CFI-2000 products, including Console Covers and Disc Drives (sold separately).",
            price: 599.99,
            image: "ps5_digital",
            store: "Best Buy"
        )
    )
}
