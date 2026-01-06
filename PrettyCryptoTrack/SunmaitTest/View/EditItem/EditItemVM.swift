//
//  EditItemVM.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI
import PhotosUI
import Combine

class EditItemVM: ObservableObject {
    
    var vm: FoodViewModel
    
    init(vm: FoodViewModel) {
        self.vm = vm
    }
    
    @Published var name: String = ""
    @Published var kcalText: String = ""
//    @Published var photoPickerItem: PhotosPickerItem?
    @Published var photoData: Data?
    @Published var showingParseError = false
    
    func update(item: FoodModel) {
        guard let kcal = Int(kcalText.trimmingCharacters(in: .whitespacesAndNewlines)) else {
            Task {
                await MainActor.run {
                    showingParseError = true
                }
            }
            return
        }
        let name = name.trimmingCharacters(in: .whitespacesAndNewlines)
        self.vm.update(item, name: name, kcal: kcal, photo: photoData)
    }
    
    func setupUI(item: FoodModel) {
        Task {
            await MainActor.run {
                self.name = item.name
                self.kcalText = String(item.kcal)
                self.photoData = item.photoData
            }
        }
    }
    
//    func loadImage(_ item: PhotosPickerItem?) {
//        Task {
//            let data = await self.vm.loadPhotoItem(item)
//            await MainActor.run { self.photoData = data }
//        }
//    }
}

