//
//  IceCreamViewModel.swift
//  Icecream
//
//  Created by Arriana Chaney on 02/05/26.
//
internal import Combine
import Foundation

@MainActor
class IceCreamViewModel: ObservableObject {
    

    @Published var iceCreams: [IceCream] = []
    @Published var favorites: Set<Int> = []
    

    func fetchIceCreams() async {
        iceCreams = [
            IceCream(
                id: 1,
                name: "Vanilla Dream",
                flavor: "Vanilla",
                image: "https://picsum.photos/200",
                description: "Classic smooth vanilla."
            ),
            IceCream(
                id: 2,
                name: "Chocolate Heaven",
                flavor: "Chocolate",
                image: "https://picsum.photos/201",
                description: "Rich chocolate delight."
            ),
            IceCream(
                id: 3,
                name: "Strawberry Bliss",
                flavor: "Strawberry",
                image: "https://picsum.photos/202",
                description: "Fresh strawberry flavor."
            )
        ]
    }
    
    func toggleFavorite(id: Int) {
        if favorites.contains(id) {
            favorites.remove(id)
        } else {
            favorites.insert(id)
        }
    }
    
    func isFavorite(id: Int) -> Bool {
        return favorites.contains(id)
    }
}
