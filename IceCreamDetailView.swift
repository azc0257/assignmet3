//
//  IceCreamDetailView.swift
//  Icecream
//
//  Created by Arriana Chaneyon 02/05/26.
//

import SwiftUI

struct IceCreamDetailView: View {
    let iceCream: IceCream
    @ObservedObject var vm: IceCreamViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                AsyncImage(url: URL(string: iceCream.image)) { image in
                    image.resizable()
                } placeholder: {
                    ProgressView()
                }
                .frame(height: 250)
                .cornerRadius(12)

                Text(iceCream.name)
                    .font(.largeTitle)
                    .bold()

                Text("Flavor: \(iceCream.flavor)")
                    .font(.title3)

                Text(iceCream.description)
                    .padding()

                Button {
                    vm.toggleFavorite(id: iceCream.id)
                } label: {
                    Label(
                        vm.isFavorite(id: iceCream.id) ? "Remove Favorite" : "Add to Favorites",
                        systemImage: "heart"
                    )
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
    }
}
