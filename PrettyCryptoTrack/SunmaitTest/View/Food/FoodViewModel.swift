//
//  FoodViewModel.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import Foundation
import Combine
import SwiftUI
import PhotosUI

class FoodViewModel: ObservableObject {
    
    private let service: FoodDataServiceProtocol
    
    private var cancellables = Set<AnyCancellable>()
    
    // Data
    @Published var items: [FoodModel] = []
    
    // Content
    @Published var totalToday: Int = 0
    @Published var inputText: String = ""
    @Published var editItem: FoodModel?
    @AppStorage("dailyGoal_key") var dailyGoal: Int = 1000
    
    // Photo
//    @Published var pickedPhotoItem: PhotosPickerItem?
    @Published var pickedImage: UIImage?
    @Published var pickedPhotoData: Data?
    
    // Delete
    @Published var itemToDelete: FoodModel?
    
    // Alert
    @Published var deleteAlertPresented: Bool = false
    
    @Published var showingParseError = false
    @Published var duplicateAlertPresented = false
    @Published var pendingAdd: (name: String, kcal: Int, photo: Data?)?
    
    init(service: FoodDataServiceProtocol) {
        self.service = service
        reload()
        self.listen_items()
    }
}

// MARK: - CRUD
extension FoodViewModel {
    
    func reload() {
        items = service.fetchTodayItems()
    }
    
    func add(_ parsed: (String, Int), photo: Data?) {
        service.add(name: parsed.0, kcal: parsed.1, photo: photo)
        reload()
    }
    
    func delete(_ item: FoodModel) {
        service.delete(item)
        reload()
    }
    
    func update(_ item: FoodModel, name: String, kcal: Int, photo: Data?) {
        service.update(item, name: name, kcal: kcal, photo: photo)
    }
    
}

// MARK: - Photo Editing
extension FoodViewModel {
    
//    func loadPhotoItem(_ item: UIImage?) async -> Data? {
//        guard let new = item else { return nil }
//        let data = try? await new.loadTransferable(type: Data.self)
//        return data ?? nil
//    }
    func loadImage(_ image: UIImage?) -> Data? {
        guard let image else { return nil }
        return image.jpegData(compressionQuality: 1)
    }
    
    func rmPhoto() {
        self.pickedPhotoData = nil
        self.pickedImage = nil
    }
}

// MARK: - View
extension FoodViewModel {
    
    func listen_items() {
        self.$items
            .sink { [weak self] new in
                guard let self else { print("Error listen_items not getting self"); return }
                self.totalToday = new.reduce(0) { $0 + $1.kcal }
            }
            .store(in: &cancellables)
    }
    
    private func isDuplicateName(_ name: String) -> Bool {
        items.contains(where: { $0.name.localizedCaseInsensitiveCompare(name) == .orderedSame })
    }
    
    func updateTodayText() { 
        self.totalToday = items.reduce(0) { $0 + $1.kcal }
    }
    
    func editGoal(_ val: Int) {
        guard val != 0 else { return }
        Task {
            await MainActor.run {
                withAnimation { self.dailyGoal = val }
            }
        }
    }
    
    func onAddTapped() {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        if let (name, kcal) = FoodInputParser().parseInput(trimmed) {
            // check duplicate by name (case-insensitive) for today's items
            if isDuplicateName(name) {
                pendingAdd = (name: name, kcal: kcal, photo: pickedPhotoData)
                duplicateAlertPresented = true
            } else {
                add((name, kcal), photo: pickedPhotoData)
            }
        } else {
            showingParseError = true
        }

        // reset input
        self.inputText = ""
        self.rmPhoto()
    }
}
