//
//  FoodDataServiceProtocol.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import Foundation


/// DI protocol
protocol FoodDataServiceProtocol {
    func fetchTodayItems() -> [FoodModel]
    func add(name: String, kcal: Int, photo: Data?)
    func update(_ item: FoodModel, name: String, kcal: Int, photo: Data?)
    func delete(_ item: FoodModel)
    func save()
}

// DEFAULT implementation
extension FoodDataServiceProtocol {
    func save() {}
}
