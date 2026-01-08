import SwiftUI
import SwiftData

struct NotesList: View {
    @Environment(\.modelContext) private var context

    @Query var notes: [Note]

    var body: some View {
        NavigationStack {
            List(notes.notes, id: \.self) { note in
                NavigationLink(value: note) {
                    NoteSummary(note: Note)
                        .padding([.top, .bottom], 10)
                        .swipeActions {
                            Button(action: {
                                context.delete(note)
                            }) {
                                Image(systemName: "trash")
                            }.tint(.red)
                        }
                }
            }
            .navigationDestination(for: Note.self) {
                note in NoteDetail(note: note)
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
                    context.insert(Note(title: "New Note", body: "New Note"))
                }
        }
        .padding(.top)
    }
}

#Preview {
    NotesList()
        .modelContainer(for: Note.self) 
}