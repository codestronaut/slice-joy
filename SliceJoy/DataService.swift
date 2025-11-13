//
//  DataService.swift
//  SliceJoy
//
//  Created by Aditya Rohman on 10/11/25.
//

import Foundation

struct DataService {
    func getData() -> [Pizza] {
        if let url = Bundle.main.url(forResource: "Data", withExtension: "json") {
            do {
                let data = try Data(contentsOf: url)
                let decoder = JSONDecoder()
                
                do {
                    let pizzas = try decoder.decode([Pizza].self, from: data)
                    return pizzas
                } catch  {
                    print("Couldn't parse the JSON: \(error)")
                }
            } catch {
                print("Couldn't read the file: \(error)")
            }
        }
        
        return [Pizza]()
    }
}
