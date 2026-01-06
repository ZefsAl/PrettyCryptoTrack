//
//  SwiftUIView.swift
//  PrettyCryptoTrack
//
//  Created by Serj_M1Pro on 06.01.2026.
//

import SwiftUI

struct RootTabView: View {

    enum Tab {
        case home
        case list
        case profile
    }

    @State private var selectedTab: Tab = .home
    
     @StateObject private var homeViewModel = HomeViewModel()

    var body: some View {
        TabView(selection: $selectedTab) {
            
            FoodView(vm: Self.setViewModel())
                .tabItem { Label("Home", systemImage: "house") }
                .tag(Tab.home)
            
            NavigationView {
                HomeView()
                    .navigationBarHidden(true)
                Color.red
            }
            .navigationViewStyle(.stack)
            .environmentObject(homeViewModel)
            .tag(Tab.list)
            .tabItem { Label("Trends", systemImage: "chart.line.uptrend.xyaxis") }
        }
    }
    
    
    static func setViewModel() -> FoodViewModel {
        return FoodViewModel(service: FoodDataService())
    }
}

#Preview {
    RootTabView()
}
