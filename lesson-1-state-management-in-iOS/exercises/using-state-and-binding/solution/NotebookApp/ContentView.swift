//
//  ContentView.swift
//  NotebookApp
//

import SwiftUI

struct ContentView: View {
    @State var notes: [Note]

    var body: some View {
        NavigationStack {
            List(notes, id: \.self) { note in
                NavigationLink(value: note) {
                    NoteSummary(note: Note)
                        .padding([.top, .bottom], 10)
                }
            }
            .navigationDestination(for: Note.self) {
                note in NoteDetail(note: Note)
            }
        }
        ZStack {
            Circle()
                .fill()
                .frame(height: 48)
                .foregroundStyle(.orange)
            Image(systemName: "plus")
                .imageScale(.large)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .onTapGesture {
                    notes.append(Note(title: "New Note", body: "New Note"))
                }
        }
    }
}

#Preview {
    ContentView(notes: [
        Note(title: "Note A", body: "Note body"),
        Note(title: "Note B", body: "Note body"),
        Note(title: "Note C", body: "Note body"),
        Note(title: "Note D", body: "Note body")
    ])
}
