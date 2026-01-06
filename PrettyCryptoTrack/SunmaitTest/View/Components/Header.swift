//
//  Header.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI

struct Header: View {
    
    @Binding var totalToday: Int
    @Binding var dailyGoal: Int
    var editGoal: (Int) -> Void
    
    @State private var showAlert: Bool = false
    @State private var inputText: String = ""
    
    var body: some View {
        HStack {
            Button {
                self.showAlert.toggle()
            } label: {
                Image(systemName: "pencil.line")
                    .font(.system(size: 18, weight: .bold))
                    .padding(.horizontal, 8)
            }
            .buttonStyle(.bordered)
            .tint(.secondaryText)

            VStack(spacing: 8) {
                ProgressView(value: min(Double(totalToday) / Double(dailyGoal), 1.0))
                    .scaleEffect(x: 1, y: 2, anchor: .center)
                    .animation(.spring(), value: totalToday)
                
                HStack {
                    Text("Goal: \(dailyGoal)$")
                        .font(.caption)
                        .foregroundStyle(Color.theme.secondaryText)
                    Spacer()
                    Text("Left: \(max(0, dailyGoal - totalToday))$")
                        .font(.caption)
                        .foregroundStyle(Color.theme.secondaryText)
                }
            }
        }
        
        .alert("Enter the value", isPresented: $showAlert) {
            TextField("Text...", text: $inputText)
                .keyboardType(.numberPad)
                .onAppear { self.inputText = String(self.dailyGoal) }
            
            Button("OK") {
                guard let inputText = Int(inputText) else { return }
                self.editGoal(inputText)
            }
            
            Button("Cancel", role: .cancel) { }
        } message: {
            Text("Enter your details and confirm.")
        }
    }
}

struct Header_TESTPREVIEW: View {
    @State var totalToday: Int = 10
    @State var dailyGoal: Int = 100
    
    var body: some View {
        Header(totalToday: $totalToday, dailyGoal: $dailyGoal) { _ in }
    }
}
#Preview {
    Header_TESTPREVIEW()
}
