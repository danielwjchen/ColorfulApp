//
//  ColorfulAppApp.swift
//  ColorfulApp
//
//  Created by Daniel Chen on 3/3/26.
//

import SwiftUI

@main
struct ColorfulAppApp: App {
  var body: some Scene {
    WindowGroup {
      ContentView()
        .background(WindowAccessor())
    }
    .windowStyle(.hiddenTitleBar)  // Optional: Gives a modern, sleek look
    .windowToolbarStyle(.unified)
  }
}

// Helper to access the underlying NSWindow for deep customization
struct WindowAccessor: NSViewRepresentable {
  func makeNSView(context: Context) -> NSView {
    let view = NSView()
    DispatchQueue.main.async {
      if let window = view.window {
        window.backgroundColor = NSColor(
          red: 53 / 255, green: 126 / 255, blue: 60 / 255, alpha: 1.0)
        window.isMovableByWindowBackground = true
      }
    }
    return view
  }

  func updateNSView(_ nsView: NSView, context: Context) {}
}
