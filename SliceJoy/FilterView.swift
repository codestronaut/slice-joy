//
//  FilterView.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import SwiftUI

enum Filter: String, CaseIterable, Identifiable {
    case all, vegan, vegetarian, spicy

    var id: String { self.rawValue }
    var displayName: String {
        switch self {
        case .all: return "All"
        case .vegan: return "🌱 Vegan"
        case .vegetarian: return "🧀 Vegetarian"
        case .spicy: return "🌶️ Spicy"
        }
    }
}

struct FilterChip: View {
    let filter: Filter
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button {
            action()
            print("\(filter.displayName) tapped!")
        } label: {
            Text(filter.displayName)
                .font(.body)
                .fontDesign(.rounded)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
        }
        .buttonStyle(.glass)
        .opacity(isSelected ? 1.0 : 0.6)
        .animation(.spring(response: 0.3), value: isSelected)
        .sensoryFeedback(
            .impact(weight: .heavy, intensity: 0.9),
            trigger: isSelected
        )
    }
}

struct FilterView: View {
    @Binding var selectedFilter: Filter

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(Filter.allCases) { filter in
                    FilterChip(
                        filter: filter,
                        isSelected: filter == selectedFilter
                    ) {
                        selectedFilter = filter
                    }
                }
            }
        }
        .scrollClipDisabled(true)
    }
}

#Preview {
    FilterView(selectedFilter: Binding<Filter>.constant(.all))
}
