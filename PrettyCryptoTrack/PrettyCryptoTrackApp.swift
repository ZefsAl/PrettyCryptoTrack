//
//  PrettyCryptoTrackApp.swift
//  PrettyCryptoTrack
//
//  Created by Serj_M1Pro on 05.01.2026.
//

import SwiftUI

@main
struct SwiftyCryptoApp: App {
    
    @State var showLaunchView = true
    
    init() {
        UINavigationBar.appearance().largeTitleTextAttributes = [.foregroundColor: UIColor(.theme.accent)]
        UINavigationBar.appearance().titleTextAttributes = [.foregroundColor: UIColor(.theme.accent)]
        UINavigationBar.appearance().tintColor = UIColor(.theme.accent)
        UITableView.appearance().backgroundColor = UIColor(.theme.background)
    }
    
//    @StateObject private var homeViewModel = HomeViewModel()
    
//    let var isOnboardingCompleted: Bool = UserDefaults.standard.bool(forKey: "isOnboardingCompleted")
    
    var body: some Scene {
        WindowGroup {
            
//            OnboardingView

                        ZStack {
            RootTabView()
            
//            ZStack {
//                NavigationView {
//                    HomeView()
//                        .navigationBarHidden(true)
//                }
//                .navigationViewStyle(.stack)
//                .environmentObject(homeViewModel)
                
                ZStack {
                    if showLaunchView {
                        LaunchView(show: $showLaunchView)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }.zIndex(2)
            }
        }
    }
}
