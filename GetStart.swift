//
//  GetStart.swift
//  Smart Room Designer
//
//  Created by SAIL on 16/12/25.
//

import SwiftUI

struct GetStartView: View {
    
    
    
    
      @Binding var path: NavigationPath
                                         
    var body: some View {
        ZStack {
            // MARK: - Background Gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color.orange,
                    Color.purple
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 28) {
                
                // MARK: - Header (Smart Room)
                HStack(spacing: 12) {
                    Image(systemName: "paintbrush")
                        .foregroundColor(.white)
                        .padding(10)
                        .background(Color.white.opacity(0.25))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    
                    Text("Smart Room")
                        .font(.custom("IrishGrover-Regular", size: 26))
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 24)
                .padding(.vertical, 12)
                .background(Color.white.opacity(0.2))
                .clipShape(RoundedRectangle(cornerRadius: 22))
                .padding(.top, 40)
                
                Spacer()
                
                // MARK: - Title
                VStack(spacing: 8) {
                    Text("Design Your")
                        .font(.custom("IrishGrover-Regular", size: 44))
                        .foregroundColor(.white)
                    
                    Text("Dream Space")
                        .font(.custom("IrishGrover-Regular", size: 40))
                        .foregroundColor(.black)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(Color.yellow)
                        .clipShape(RoundedRectangle(cornerRadius: 8))
                }
                
                // MARK: - Description Box
                Text("""
                Transform your home with
                AI-powered interior design tools.
                Visualize, plan, and shop
                in one place.
                """)
                .font(.custom("Zapfino", size: 16))
                .foregroundColor(.black)
                .multilineTextAlignment(.center)
                .padding(20)
                .frame(maxWidth: 320)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.black.opacity(0.6), lineWidth: 1)
                )
                
                Spacer()
                
                // MARK: - Get Started Button
                Button(action: {
                    path.append(AppRoute.secondpageView)
                }) {
                    HStack {
                        Text("Get Started")
                            .font(.system(size: 18, weight: .semibold))
                        
                        Image(systemName: "arrow.right")
                    }
                    .foregroundColor(.pink)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(Color.white)
                    .clipShape(Capsule())
                    .shadow(radius: 5)
                }
                .padding(.bottom, 40)
            }
        }
    }
}


