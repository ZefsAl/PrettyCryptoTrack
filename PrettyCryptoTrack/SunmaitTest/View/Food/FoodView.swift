//
//  MainScreen.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI
import SwiftData
import PhotosUI

struct FoodView: View {
    
//    @Environment(\.modelContext) private var modelContext
    @StateObject var vm: FoodViewModel
    
    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                
                VStack(spacing: 0) {
                    TotalView(totalToday: self.$vm.totalToday)
                        .padding(.top, 40)
                        .padding(.bottom, 16)
                    Header(totalToday: self.$vm.totalToday, dailyGoal: self.$vm.dailyGoal) { self.vm.editGoal($0) }
                }

                InputRow(
                    pickedImage: self.$vm.pickedImage,
                    pickedPhotoData: self.$vm.pickedPhotoData,
                    inputText: self.$vm.inputText,
                    add: { self.vm.onAddTapped() },
                    rmPhoto: { self.vm.rmPhoto() }
                )
                .padding(.top, 60)
                
                FoodList(vm: self.vm)
            }
            .padding(.horizontal)
            .background(
                ZStack(alignment: .top) {
                    Image("Frame 34").scaledToFit().zIndex(1)
                    Color.theme.background
                        .zIndex(0)
                }
                    .ignoresSafeArea(.all)
            )
            // 1 - Error
            .alert("Invalid format", isPresented: self.$vm.showingParseError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text("Enter text in the following format: name and calorie count. For example: \"Mark +95$\"")
            }
            // 2 - Notice
            .alert("There is already a product with this name.", isPresented: self.$vm.duplicateAlertPresented) {
                Button("Cancel", role: .cancel) {
                    self.vm.pendingAdd = nil
                }
                Button("Add anyway") {
                    if let p = self.vm.pendingAdd {
                        self.vm.add((p.name, p.kcal), photo: p.photo)
                    }
                    self.vm.pendingAdd = nil
                }
            } message: {
                Text("Are you sure you want to add an funds account with the same name?")
            }
            // 3 - Deleting
            .alert("Delete funds accounting?", isPresented: self.$vm.deleteAlertPresented, presenting: self.vm.itemToDelete) { item in
                Button("Cancel", role: .cancel) {
                    self.vm.itemToDelete = nil
                }
                Button("Delete", role: .destructive) {
                    self.vm.delete(item)
                    self.vm.itemToDelete = nil
                }
            } message: { item in
                Text("Are you sure you want to delete \"\(item.name)\" (\(item.kcal)$)?")
            }
        }
        
        // Edit Item View
        .sheet(item: self.$vm.editItem, content: { item in
            EditItemView(vm: self.vm, item: item)
//                .environment(\.modelContext, modelContext)
        })
        
        // Picked Photo Item
        .onChange(of: self.vm.pickedImage) { new in
            Task {
                let data = self.vm.loadImage(new)
                withAnimation { self.vm.pickedPhotoData = data }
            }
        }
        
        
    }
}


struct FoodView_TESTPREVIEW: View {
    
    var body: some View {
        FoodView(vm: RootTabView.setViewModel())
    }
}

#Preview {
    FoodView_TESTPREVIEW()
}
