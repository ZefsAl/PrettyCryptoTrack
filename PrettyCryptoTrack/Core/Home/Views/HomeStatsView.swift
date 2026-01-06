//
//  HomeStatsView.swift
//  SwiftyCrypto
//
//  Created by varunbhalla19 on 06/01/23.
//

import SwiftUI

struct HomeStatsView: View {
    
    @Binding var showPortfolio: Bool
    @EnvironmentObject private var homeViewModel: HomeViewModel
    
    var body: some View {
        HStack {
            ForEach(homeViewModel.statistics) { stat in
                StatsView(stat: stat)
                    .frame(width: UIScreen.main.bounds.width / 3)
                    .onAppear {
                        print(stat.value)
                    }
            }
        }
        .frame(width: UIScreen.main.bounds.width, alignment: showPortfolio ? .trailing : .leading)
    }
}

struct HomeStatsView_Previews: PreviewProvider {
    static var previews: some View {
        
        
        Group {
            HomeStatsView(
                showPortfolio: .constant(true)
            )
            .previewLayout(.sizeThatFits)
            .environmentObject(dev.homeVm)
            
            HomeStatsView(
                showPortfolio: .constant(false)
            )
            .previewLayout(.sizeThatFits)
            .preferredColorScheme(.dark)
            .environmentObject(dev.homeVm)
        }
        
    }
}
