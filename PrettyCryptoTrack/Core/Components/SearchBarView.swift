//
//  SearchBarView.swift
//  SwiftyCrypto
//
//  Created by varunbhalla19 on 04/01/23.
//

import SwiftUI

struct SearchBarView: View {
    
    let placeholder: String
    /// width = horizontal, height = vertical
    @State var padding: CGSize = CGSize(width: 16, height: 16)
    @State var systemNameImg: String? = "magnifyingglass"
    @State var bgTint: Color = Color.theme.background
    @Binding var text: String

    var body: some View {
        HStack {
            if let systemNameImg {
                Image(systemName: systemNameImg)
                    .foregroundColor( text.isEmpty ? .theme.secondaryText : .theme.accent)
            }
            
            TextField(self.placeholder, text: $text)
                .foregroundColor(.theme.accent)
                .overlay(
                    Image(systemName: "xmark.circle.fill")
                        .padding()
                        .offset(x: 8)
                        .foregroundColor(.theme.accent)
                        .opacity(text.isEmpty ? .zero : 1)
                        .onTapGesture {
                            endEditing()
                            text = ""
                        }
                    ,alignment: .trailing
                )
                .autocorrectionDisabled()
                .keyboardType(.alphabet)
                .submitLabel(.done)
            
        }
        .font(.headline)
        .padding()
        .background(
            Capsule()
                .fill(bgTint)
                .shadow(color: .theme.accent.opacity(1), radius: 12, x: .zero, y: .zero)
        )
        .padding(.vertical, padding.height)
        .padding(.horizontal, padding.width)
        
    }
}

struct SearchBarView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            
            SearchBarView(placeholder: "Search by name", text: .constant(""))
                .previewLayout(.sizeThatFits)
            
            SearchBarView(placeholder: "Search by name", text: .constant("Coin"))
                .previewLayout(.sizeThatFits)
                .preferredColorScheme(.dark)
        }
        
    }
}
