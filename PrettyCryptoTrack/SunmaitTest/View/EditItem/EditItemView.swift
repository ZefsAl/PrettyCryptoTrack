//
//  EditItemView.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI
import PhotosUI
import RealmSwift
//import SwiftData

struct EditItemView: View {
    @Environment(\.dismiss) private var dismiss

//    @StateObject var vm: FoodViewModel
//    @Bindable var item: FoodModel
//    @StateObject var eivm: EditItemVM
    //    @StateObject var vm: FoodViewModel
    //    @Bindable var item: FoodModel
    //    @StateObject var eivm: EditItemVM
        //    init(vm: StateObject<FoodViewModel>, item: FoodModel) {
        //        self._vm = vm
        //        self.item = item
        //        self._eivm = StateObject(wrappedValue: EditItemVM(vm: vm.wrappedValue))
        //    }
    
    
    @ObservedObject var vm: FoodViewModel
    @ObservedRealmObject var item: FoodModel
    @StateObject var eivm: EditItemVM

    init(vm: FoodViewModel, item: FoodModel) {
        self.vm = vm
        self._item = ObservedRealmObject(wrappedValue: item)
        self._eivm = StateObject(wrappedValue: EditItemVM(vm: vm))
    }

    


    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Данные")) {
                    TextField("Название", text: $eivm.name)
                    TextField("Калории", text: $eivm.kcalText)
                        .keyboardType(.numberPad)
                }

                Section(header: Text("Фото")) {
                    if let data = eivm.photoData, let ui = UIImage(data: data) {
                        Image(uiImage: ui)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 240)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
//                    PhotosPicker(selection: $eivm.photoPickerItem, matching: .images) {
//                        Text("Выбрать фото")
//                    }
                }

                Section {
                    Button("Сохранить") {
                        self.eivm.update(item: self.item)
                        self.dismiss()
                    }
                }
            }
            .navigationTitle("Редактировать")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отменить") { dismiss() }
                }
            }
            .onAppear { self.eivm.setupUI(item: self.item) }
            .onDisappear { self.vm.updateTodayText() }
//            .onChange(of: eivm.photoPickerItem) { self.eivm.loadImage($0) }
            .alert("Неверное значение калорий", isPresented: $eivm.showingParseError) {
                Button("OK", role: .cancel) {}
            }
        }
    }
}
