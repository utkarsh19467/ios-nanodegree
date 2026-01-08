//
//  NotebookApp.swift
//  NotebookApp
//

import SwiftUI

@main
struct NotebookApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView(notes: [
                Note(title: "Note A", body: "Note body"),
                Note(title: "Note B", body: "Note body"),
                Note(title: "Note C", body: "Note body"),
                Note(title: "Note D", body: "Note body")
            ])
        }
    }
}
