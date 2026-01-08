//
//  ContentView.swift
//  NotebookApp
//

import SwiftUI

struct ContentView: View {
      // Add @State property here for notes array
      // var notes: [Note]

      var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello World!")
        }
        .padding()
      }
}

#Preview {
      ContentView()
}
