//
//  TotalView.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import SwiftUI

struct TotalView: View {
    
    @State var title: String = "Total balance"
    @Binding var totalToday: Int
    
    var body: some View {
        VStack {
            Text(self.title)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("\(totalToday)$")
                .font(.system(size: 48, weight: .regular, design: .rounded))
                .scaleEffect(totalToday == 0 ? 0.95 : 1.0)
                .animation(.spring(), value: totalToday)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.vertical, 0)
    }
}

#Preview {
    TotalView(totalToday: .constant(1000))
}
