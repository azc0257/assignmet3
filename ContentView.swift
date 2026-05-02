//
//  ContentView.swift
//  Icecream
//
//  Created by Vaibhav Gupta on 02/05/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject var vm = IceCreamViewModel()

    var body: some View {
        NavigationStack {
            IceCreamListView(vm: vm)
                .navigationTitle("Ice Creams 🍦")
        }
        .task {
            await vm.fetchIceCreams()
        }
    }
}
