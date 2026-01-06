//
//  FoodList.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI

struct FoodList: View {
    
    @StateObject var vm: FoodViewModel
    
//    @State var bgState: Bool = false
    var body: some View {
        
        List {
            ForEach(vm.items) { item in
                HStack(spacing: 12) {
                    if let data = item.photoData, let ui = UIImage(data: data) {
                        Image(uiImage: ui)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 56, height: 56)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(radius: 1)
                    }

                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)
                        Text("\(item.kcal)$")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(8)
                .listRowBackground(
                    RoundedRectangle(cornerRadius: 24)
                        .fill(Color.white.opacity(0.1))
                        .padding(
                            EdgeInsets(
                                top: 6,
                                leading: 0,
                                bottom: 6,
                                trailing: 0
                            )
                        )
                )
                .listRowSeparator(.hidden)
                .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                    // Edit
                    Button {
                        self.vm.editItem = item
                    } label: {
                        Label("Edit", systemImage: "pencil")
                    }
                    .tint(.theme.accent)
                    
                    // Delete
                    Button(role: .destructive) {
                        self.vm.itemToDelete = item
                        self.vm.deleteAlertPresented = true
                    } label: {
                        Label("Delete", systemImage: "trash")
                    }
                }
            }
        }
        .listStyle(.plain)
//        .padding(.horizontal)
    }
}


struct FoodList_TESTPREVIEW: View {
    
    let vm = RootTabView.setViewModel()
    var body: some View {
        FoodList(vm: vm)
            .onAppear {
                vm.items.append(FoodModel(name: "Some", kcal: 1, date: Date(), photoData: nil))
                vm.items.append(FoodModel(name: "Someaa", kcal: 2, date: Date(), photoData: nil))
            }
            .background(Color.theme.background)
    }
}

#Preview {
    FoodList_TESTPREVIEW()
}
