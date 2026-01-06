import Foundation
import RealmSwift

final class FoodModel: Object, ObjectKeyIdentifiable {

    @Persisted(primaryKey: true)
    var id: ObjectId

    @Persisted
    var name: String

    @Persisted
    var kcal: Int

    @Persisted
    var date: Date

    @Persisted
    var photoData: Data?

    convenience init(
        name: String,
        kcal: Int,
        date: Date = Date(),
        photoData: Data?
    ) {
        self.init()
        self.name = name
        self.kcal = kcal
        self.date = date
        self.photoData = photoData
    }
}
