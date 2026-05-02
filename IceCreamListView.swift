//
//  IceCreamListView.swift
//  Icecream
//
//  Created by Vaibhav Gupta on 02/05/26.
//

import SwiftUI

struct IceCreamListView: View {
    @ObservedObject var vm: IceCreamViewModel

    var body: some View {
        List(vm.iceCreams) { iceCream in
            NavigationLink(destination: IceCreamDetailView(iceCream: iceCream, vm: vm)) {
                HStack {
                    AsyncImage(url: URL(string: iceCream.image)) { image in
                        image.resizable()
                    } placeholder: {
                        ProgressView()
                    }
                    .frame(width: 60, height: 60)
                    .cornerRadius(10)

                    VStack(alignment: .leading) {
                        Text(iceCream.name)
                            .font(.headline)
                        Text(iceCream.flavor)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()

                    Button {
                        vm.toggleFavorite(id: iceCream.id)
                    } label: {
                        Image(systemName: vm.isFavorite(id: iceCream.id) ? "heart.fill" : "heart")
                            .foregroundColor(.red)
                    }
                }
            }
        }
    }
}
