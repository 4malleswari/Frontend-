//
//  secondpage.swift
//  Smart Room Designer
//
//  Created by SAIL on 16/12/25.
//

import SwiftUI

struct secondpageView: View {
    @Binding var path: NavigationPath
                                     
    
    var body: some View {
        ZStack {
            Color.white
                .ignoresSafeArea()
            
            VStack(spacing: 24) {
                
                // MARK: - Title
                Text("Three simple steps to your\nperfect room.")
                    .font(.custom("IrishGrover-Regular", size: 26))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.black)
                    .padding(.top, 40)
                
                // MARK: - Feature Cards
                VStack(spacing: 18) {
                    FeatureCard(
                        title: "AI Paint Visualizer",
                        subtitle: "See any color on your walls instantly.",
                        icon: "paintpalette.fill",
                        colors: [Color.orange, Color.pink]
                    )
                    
                    FeatureCard(
                        title: "Smart Room Layout",
                        subtitle: "Optimize your space with intelligent furniture arrangement.",
                        icon: "square.grid.2x2.fill",
                        colors: [Color.cyan, Color.blue]
                    )
                    
                    FeatureCard(
                        title: "Shop the Look",
                        subtitle: "Buy furniture and decor directly from your designs.",
                        icon: "bag.fill",
                        colors: [Color.purple, Color.pink]
                    )
                }
                .padding(.horizontal)
                
                Spacer()
                
                // MARK: - Create Account Button
                Button(action: {
                    path.append(AppRoute.createaccount)
                }) {
                    Text("Create Account")
                        .font(.custom("IrishGrover-Regular", size: 22))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [Color.black, Color.blue.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .clipShape(Capsule())
                        .shadow(color: Color.blue.opacity(0.4), radius: 10)
                }
                .padding(.horizontal)
                
                // MARK: - Log In Button
                Button(action: {
                    path.append(AppRoute.login)
                }) {
                    Text("Log In")
                        .font(.custom("IrishGrover-Regular", size: 22))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.gray.opacity(0.85))
                        .clipShape(Capsule())
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
        }
    }
}

// MARK: - Feature Card Component
struct FeatureCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let colors: [Color]
    
    var body: some View {
        HStack(spacing: 16) {
            // Icon
            ZStack {
                LinearGradient(
                    colors: colors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                
                Image(systemName: icon)
                    .foregroundColor(.white)
                    .font(.system(size: 22))
            }
            .frame(width: 50, height: 50)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            
            // Text
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.custom("IrishGrover-Regular", size: 18))
                    .foregroundColor(.black)
                
                Text(subtitle)
                    .font(.system(size: 14))
                    .foregroundColor(.gray)
            }
            
            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

