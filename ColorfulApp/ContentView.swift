//
//  ContentView.swift
//  ColorfulApp
//
//  Created by Daniel Chen on 3/3/26.
//

import SwiftUI

struct ContentView: View {
  var body: some View {
    ZStack {
      // 1. The Gradient Background
      // Custom colors: A deep midnight blue to a subtle slate
      LinearGradient(
        colors: [
          Color(red: 90 / 255, green: 160 / 255, blue: 96 / 255),
          Color(
            red: 53 / 255, green: 126 / 255, blue: 60 / 255),
        ],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
      )
      .ignoresSafeArea()  // Critical for filling the title bar area
      VStack {
        Image(systemName: "globe")
          .imageScale(.large)
          .foregroundStyle(.tint)
        Text("Hello, world!")
      }
      .padding()
    }
  }
}

#Preview {
  ContentView()
}
