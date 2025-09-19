import UIKit

//1. Створіть клас `Smartwatch`, який має властивості: бренд (тип `String`), модель (тип `String?`), водонепроникність (тип `Bool?`).
//2. Напишіть функцію `watchDescription(watch: Smartwatch)`, яка виводить опис смарт-годинника, враховуючи опціональні значення для моделі та водонепроникності. Також додайте аналогічну функцію як метод класу.
//3. Створіть масив смарт-годинників і використайте функцію для опису кожного з них.
//4. Створіть клас `User`, який має властивості: ім’я (тип `String`), годинник (тип `Smartwatch?`). Напишіть метод для виведення інформації про смарт-годинник користувача.
//5. Створіть перерахування `WatchType`, яке має значення: `fitness`, `luxury`, `standard`. Додайте це поле до класу `Smartwatch`.


enum WatchType {
    case fitness
    case luxury
    case standard
}

class Smartwatch {
    var brand: String
    var model: String?
    var waterProof: Bool?
    var watchType: WatchType
    
    init(brand: String, model: String? = nil, waterProof: Bool? = nil, watchType: WatchType) {
        self.brand = brand
        self.model = model
        self.waterProof = waterProof
        self.watchType = watchType
    }
    
    func watchInfo() {
        print("Brand: \(brand)")
        if let model = model {
            print("Model: \(model)")
        } else {
            print("Model: unknown")
        }
        
        if let waterProof = waterProof {
            print("WaterProof: \(waterProof ? "Yes" : "No")")
        } else {
            print("WaterProof: unknown")
        }
        
        print("Watch Type: \(watchType)")
    }
}

func watchDescription(watch: Smartwatch) {
    print("Brand: \(watch.brand)")
    print("Model: \(watch.model ?? "Unknown")")
    if let waterProof = watch.waterProof {
        print("Waterproof: \(waterProof ? "Yes" : "No")")
    } else {
        print("Waterproof: Unknown")
    }
    print("Type: \(watch.watchType)")
}

let watch1 = Smartwatch(brand: "Orient", model: "Mako III", waterProof: false, watchType: .standard)
let watch2 = Smartwatch(brand: "Casio", waterProof: true, watchType: .fitness)
let watch3 = Smartwatch(brand: "Seiko", model: nil, waterProof: true, watchType: .luxury)

let watchArray = [watch1, watch2, watch3]

for watch in watchArray {
    watchDescription(watch: watch)
}

class User {
    var name: String
    var watch: Smartwatch?
    
    init(name: String, watch: Smartwatch?) {
        self.name = name
        self.watch = watch
    }
    
    func userInfo() {
        print("Name: \(name)")
        if let watch = watch {
            watch.watchInfo()
        } else {
            print("No smartwatch")
        }
    }
}

let user1 = User(name: "Andriy Antonyk", watch: watch2)
user1.userInfo()
