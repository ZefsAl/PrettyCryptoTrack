//
//  ContentView.swift
//  PrettyCryptoTrack
//
//  Created by Serj_M1Pro on 05.01.2026.
//

import SwiftUI

struct OnboardingPage: Identifiable {
    let id = UUID()
    let title: String
    let highlighted: String
    let subtitle: String
    let img: String
}

let onboardingPages: [OnboardingPage] = [
    OnboardingPage(
        title: "Track Your",
        highlighted: "Income & Expenses",
        subtitle: "Easily record every transaction and keep your finances organized.",
        img: "onb_img1"
    ),
    OnboardingPage(
        title: "Understand Your",
        highlighted: "Money Flow",
        subtitle: "Analyze income and spending patterns to make better decisions.",
        img: "onb_img2"
    ),
    OnboardingPage(
        title: "Stay",
        highlighted: "Financially Confident",
        subtitle: "Take control of your money and plan your financial future.",
        img: "onb_img3"
    )
]

struct OnboardingView: View {

    @State private var selection = 0
    @State private var currImg: String = "onb_img1"
    
    var body: some View {
        ZStack {


            VStack {
                TabView(selection: $selection) {
                    ForEach(Array(onboardingPages.enumerated()), id: \.offset) { index, page in
                        OnboardingPageView(page: page)
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                .onChange(of: selection) { new in
                    withAnimation(.smooth) {
                        self.currImg = switch new {
                        case 0: "onb_img1"
                        case 1: "onb_img2"
                        case 2: "onb_img3"
                        default: "onb_img1"
                        }
                    }
                }

                Spacer()
                
                PageIndicator(current: selection, total: onboardingPages.count)
                    .padding(.bottom, 32)

                Button(action: nextAction) {
                    Text(selection == onboardingPages.count - 1 ? "Get Started" : "Continue")
                        .font(.system(size: 19, weight: .bold))
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Capsule().fill(Color.orange))
                }
                .padding(.horizontal)
                .padding(.bottom, 24)
                
            }
        }
        .background {
            ZStack() {
                Image(currImg)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                    .ignoresSafeArea()
            }
            
        }
    }

    private func nextAction() {
        if selection < onboardingPages.count - 1 {
            withAnimation(.smooth) {
                selection += 1
            }
        } else {
            // finish onboarding
        }
    }
}


struct OnboardingPageView: View {

    let page: OnboardingPage

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Spacer()

            Text(page.title)
                .font(.system(size: 36, weight: .medium))
                .foregroundColor(.white)

            Text(page.highlighted)
                .font(.system(size: 36, weight: .medium))
                .foregroundColor(.orange)

            Text(page.subtitle)
                .font(.body)
//                .foregroundColor(.white.opacity(0.8))
                .foregroundColor(.theme.secondaryText)
                .padding(.top, 8)
        }
        .padding(.bottom, 44)
    }
}

//struct BackgroundView: View {
//    var body: some View {
//        VStack {
////            Color.green
//            Circle().fill(LinearGradient(
//                gradient: Gradient(colors: [
//                    Color.orange.opacity(0.9),
//                    Color.red.opacity(0.9),
//                    Color.black,
//                    Color.black,
//                    Color.black,
//                ]),
//                startPoint: .top,
//                endPoint: .bottom
//            ))
////                    .blur(radius:  40)
//            .ignoresSafeArea()
////            .frame(width: 700, height: 700)
//        }
//        
//            .clipped()
//    }
//}

struct PageIndicator: View {

    let current: Int
    let total: Int

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<total, id: \.self) { index in
                Circle()
                    .fill(index == current ? Color.orange : Color.white.opacity(0.3))
                    .frame(width: 8, height: 8)
            }
        }
    }
}

#Preview {
    OnboardingView()
}
