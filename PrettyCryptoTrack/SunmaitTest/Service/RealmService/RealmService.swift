//
//  RealmService.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 05.01.2026.
//

import Foundation
import RealmSwift

// RealmService
final class FoodDataService: FoodDataServiceProtocol {

    private let realm: Realm

    init(realm: Realm = try! Realm()) {
        self.realm = realm
    }

    func fetchTodayItems() -> [FoodModel] {
        let calendar = Calendar.current

        let startOfDay = calendar.startOfDay(for: Date())
        let endOfDay = calendar.date(byAdding: .day, value: 1, to: startOfDay)!

        let results = realm.objects(FoodModel.self)
            .filter("date >= %@ AND date < %@", startOfDay, endOfDay)
            .sorted(byKeyPath: "date", ascending: false)

        return Array(results)
    }

    func add(name: String, kcal: Int, photo: Data?) {
        let item = FoodModel(
            name: name,
            kcal: kcal,
            date: Date(),
            photoData: photo
        )

        try? realm.write {
            realm.add(item)
        }
    }

    func update(_ item: FoodModel, name: String, kcal: Int, photo: Data?) {
        try? realm.write {
            item.name = name
            item.kcal = kcal
            item.photoData = photo
        }
    }

    func delete(_ item: FoodModel) {
        try? realm.write {
            realm.delete(item)
        }
    }
    
}
