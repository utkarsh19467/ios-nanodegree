//
//  ContentView.swift
//  NotebookApp
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    var body: some View {
        HStack {
            Text("Notebook")
                .font(.title)
        }
        .padding([.leading, .trailing])
        NoteList()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Note.self)
}
