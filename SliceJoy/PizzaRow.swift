//
//  PizzaRow.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import SwiftUI

struct PizzaRow: View {
    var pizza: Pizza

    var body: some View {
        HStack {
            Image(pizza.image)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
            VStack(alignment: .leading) {
                HStack {
                    Text(pizza.name)
                        .font(.title3)
                    if pizza.isVegan {
                        Text("🌱")
                            .padding(.leading, 4)
                    }
                    if pizza.isVegetarian {
                        Text("🧀")
                            .padding(.leading, 4)
                    }
                    if pizza.isSpicy {
                        Text("🌶️")
                            .padding(.leading, 4)
                    }
                }
                Text(pizza.description)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(2)
            }
            .padding(.horizontal)
        }
        .padding(.horizontal)
        .padding(.bottom, 16)
    }
}

#Preview {
    PizzaRow(
        pizza: Pizza(
            image: "pepperoni",
            imageDetail: "pepperoni-detail",
            name: "Pepperoni",
            description:
                "Classic Neapolitan pizza with tomato sauce, mozzarella, and fresh basil — symbolizing Italy’s colors.",
            location: "Antica Pizzeria Brandi, Naples, Italy",
            lat: 40.8366,
            long: 14.2466,
            isVegan: true,
            isVegetarian: true,
            isSpicy: true
        )
    )
}
