//
//  File.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI
import PhotosUI


struct InputRow: View {
    

    @Binding var pickedImage: UIImage?
    @Binding var pickedPhotoData: Data?
    @Binding var inputText: String
    var add: () -> Void
    var rmPhoto: () -> Void
    
    
    
    var body: some View {
        VStack {
            VStack(spacing: 16) {
                SearchBarView(
                    placeholder: "For example: Mike Brown +95$",
                    padding: CGSize(width: 0, height: 0),
                    systemNameImg: nil,
                    bgTint: .white.opacity(0.1),
                    text: $inputText
                )
                HStack(spacing: 8) {
                    attachedImg()
                    //
                    Button {
                        withAnimation { self.add() }
                    } label: {
                        Text("Add")
                            .bold()
                            .padding(4)
                            .frame(maxWidth: .infinity, alignment: .center)
                    }
                    .disabled(inputText.isEmpty)
                    .buttonStyle(.bordered)
                    .tint(.theme.accent)
                }
            }
            
            
        }
    }
    
    @ViewBuilder func attachedImg() -> some View {
        HStack {
            if let data = pickedPhotoData, let ui = UIImage(data: data) {
                Image(uiImage: ui)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)
                    .transition(.scale(scale: 0))
                Button {
                    withAnimation { self.rmPhoto() }
                } label: {
                    Image(systemName: "xmark")
                        .font(.system(size: 18, weight: .bold))
                        .frame(minWidth: 30)
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)
                .transition(.scale(scale: 0))
            } else {
                PhotoPicker(image: $pickedImage, action: {})
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}



#Preview {
    @StateObject var vm: FoodViewModel = RootTabView.setViewModel()
    InputRow(
        pickedImage: .constant(nil),
        pickedPhotoData: $vm.pickedPhotoData,
        inputText: $vm.inputText,
        add: { },
        rmPhoto: { }
    )
}
