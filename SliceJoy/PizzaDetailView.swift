//
//  PizzaDetailView.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import MapKit
import SwiftUI

struct PizzaDetailView: View {
    var pizza: Pizza

    @State private var position: MapCameraPosition = .automatic

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                Image(pizza.imageDetail)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .cornerRadius(24)
                VStack(alignment: .leading) {
                    HStack(spacing: 8) {
                        Image(pizza.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 24, height: 24)
                        Text(pizza.name)
                            .font(.title)
                            .fontDesign(.rounded)
                    }
                    HStack {
                        if pizza.isVegan {
                            Text("🌱 Vegan")
                                .font(.subheadline)
                                .fontDesign(.rounded)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.green.opacity(0.15))
                                .foregroundStyle(.primary)
                                .clipShape(Capsule())
                        }
                        if pizza.isVegetarian {
                            Text("🧀 Vegetarian")
                                .font(.subheadline)
                                .fontDesign(.rounded)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.orange.opacity(0.15))
                                .foregroundStyle(.primary)
                                .clipShape(Capsule())
                        }
                        if pizza.isSpicy {
                            Text("🌶️ Spicy")
                                .font(.subheadline)
                                .fontDesign(.rounded)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 8)
                                .background(Color.red.opacity(0.15))
                                .foregroundStyle(.primary)
                                .clipShape(Capsule())
                        }
                    }
                }
                Text(pizza.description)
                    .fontDesign(.rounded)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 8) {
                    Text("The authentic spot")
                        .font(.title3)
                        .fontDesign(.rounded)
                    Text("📍 \(pizza.location)")
                        .font(.subheadline)
                        .fontDesign(.rounded)
                        .foregroundStyle(.secondary)
                    Map(position: $position) {
                        Marker(
                            pizza.location,
                            coordinate: CLLocationCoordinate2D(
                                latitude: pizza.lat,
                                longitude: pizza.long
                            )
                        )
                    }
                    .disabled(true)
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                    .padding(.vertical, 8)
                    Button {
                        openLocationInMaps()
                    } label: {
                        Text("View in Maps")
                            .font(.body)
                            .fontDesign(.rounded)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.glass)
                }
            }
            .padding()
        }
        .onAppear {
            position = .region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(
                        latitude: pizza.lat,
                        longitude: pizza.long
                    ),
                    span: MKCoordinateSpan(
                        latitudeDelta: 0.01,
                        longitudeDelta: 0.01
                    )
                )
            )
        }
    }

    func openLocationInMaps() {
        if let url = URL(
            string:
                "maps://?q=\(cleanAttractionName(name: pizza.location))&sll=\(cleanAttractionCoords(latLong: "\(pizza.lat)\(pizza.long)"))&z=10&t=s"
        ) {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }

    func cleanAttractionName(name: String) -> String {
        name.replacingOccurrences(of: " ", with: "+").folding(
            options: .diacriticInsensitive,
            locale: .current
        )
    }

    func cleanAttractionCoords(latLong: String) -> String {
        latLong.replacingOccurrences(of: " ", with: "")
    }
}

#Preview {
    PizzaDetailView(
        pizza: Pizza(
            image: "pepperoni",
            imageDetail: "pepperoni-detail",
            name: "Pepperoni",
            description:
                "Classic Neapolitan pizza with tomato sauce, mozzarella, and fresh basil — symbolizing Italy’s colors.",
            location: "Antica Pizzeria Brandi, Naples, Italy",
            lat: 40.8366,
            long: 14.2466,
            isVegan: false,
            isVegetarian: true,
            isSpicy: true
        )
    )
}
