//
//  ContentView.swift
//  Elvis
//
//  Created by Cem Aksoy on 5.11.2025.
//

import SwiftUI

struct ContentView: View {
  @State private var imageName = ""
  @State private var message = ""
  
    var body: some View {
        VStack {
          Text("What's So Funny 'Bout ")
            .font(.largeTitle)
            .fontWeight(.black)
            .foregroundStyle(.purple)
          
          Spacer()
          
          VStack {
            Image(systemName: imageName)
              .resizable()
              .scaledToFit()
              .frame(height: 400)
              .foregroundStyle(.purple)
              .padding(.horizontal, 20)
            
            Text(message)
              .font(.largeTitle)
              .fontWeight(.black)
              .foregroundStyle(.purple)
          }
          
          Spacer()
          
          HStack {
            Button("Peace") {
              imageName = "peacesign"
              message = "Peace"
            }
            
            Button("Love") {
              imageName = "heart"
              message = "Love"
            }
            
            Button("Understanding") {
              imageName = "lightbulb"
              message = "Understanding"
            }
          }
          .buttonStyle(.borderedProminent)
          .font(.title3)
          .tint(.purple)
          
          
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
