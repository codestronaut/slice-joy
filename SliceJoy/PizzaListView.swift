//
//  ContentView.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import SwiftUI

struct PizzaListView: View {
    @State var pizzas = [Pizza]()
    @State var selectedFilter: Filter = .all
    var dataService = DataService()

    var filteredPizzas: [Pizza] {
        switch selectedFilter {
        case .all: return pizzas
        case .vegan: return pizzas.filter({ $0.isVegan })
        case .vegetarian: return pizzas.filter({ $0.isVegetarian })
        case .spicy: return pizzas.filter({ $0.isSpicy })
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack {
                    ForEach(filteredPizzas) { pizza in
                        NavigationLink {
                            PizzaDetailView(pizza: pizza)
                        } label: {
                            PizzaRow(pizza: pizza)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .scrollEdgeEffectStyle(.soft, for: .vertical)
            .toolbar {
                ToolbarItem(placement: .title) {
                    FilterView(selectedFilter: $selectedFilter)
                        .safeAreaPadding(.top, 56)
                }
            }
        }
        .onAppear {
            pizzas = dataService.getData()
            print(pizzas)
        }
    }
}

#Preview {
    PizzaListView()
}
