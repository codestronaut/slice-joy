//
//  Pizza.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import Foundation

struct Pizza: Identifiable, Decodable {
    var id: UUID { UUID() }
    var image: String
    var imageDetail: String
    var name: String
    var description: String
    var location: String
    var lat: Double
    var long: Double
    var isVegan: Bool = false
    var isVegetarian: Bool = false
    var isSpicy: Bool = false
}
