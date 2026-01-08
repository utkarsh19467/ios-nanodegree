//
//  NoteSummary.swift
//  NotebookApp
//
//  Created by V Scarlata on 5/3/24.
//

import SwiftUI

struct NoteSummary: View {
    @Binding var note: Note

    var body: some View {
        HStack {
            note.starred
            ? Image(systemName: "star.fill")
                .foregroundColor(.yellow)
                .padding(.trailing)
                .onTapGesture{
                    note.starred = false
                }
            : Image(systemName: "star")
                .foregroundColor(.yellow)
                .padding(.trailing)
                .onTapGesture {
                    note.starred = true
                }
        }
        VStack(alignment: .leading) {
            Text(note.title)
                .font(.headline)
                .frame(height: 12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .lineLimit(1)
            Text(note.body)
                .frame(height: 12)
                .frame(maxWidth: .infinity, alignment: .leading)
            TextField("Body", text: $note.body)
        }
        .padding(.leading, 5)
    }
}

#Preview {
    NoteSummary(note: .constant(Note(title: "My Note", body: "Some text for a note I wrote! Some text for a note I wrote! Some text for a note I wrote!")))
}
