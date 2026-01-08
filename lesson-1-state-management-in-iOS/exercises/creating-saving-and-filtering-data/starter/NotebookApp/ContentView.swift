//
//  ContentView.swift
//  NotebookApp
//

import SwiftUI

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
        .environment(Notes(notes:[
            Note(title: "Project Launch Checklist",
                body: """
                - Finalize the project scope
                - Schedule  the kickoff meeting
                - Confirm the project team roles
                - Set up project management software
                - Prepare the initial project plan
                - Draft the communication plan
                """),
            Note(title: "Meeting Notes: Fundraising Strategy",
                body: """
                - Target a mix of angel investors and VC firms
                - Highlight recent growth metrics and future projections
                - Prepare a detailed use of funds plan
                - Schedule follow-up meetings with interested parties
                - Finalize the pitch deck based on feedback
                """),
            Note(title: "Project Launch Checklist",
                body: """
                - Complete the prototype for the new feature by wednesday.
                - Review the latest user feedback and adjust the roadmap.
                - Schedule one-to-one meetings with the development team
                - Allocate time for personal learning and development
                """)
        ]))
}
