struct NoteDetail: View {
    @State var note: Note

    var body: some View {
        VStack {
            Text("title")
            .font(.caption)
            .frame(maxWidth: .infinity,
            alignment: .leading)
        TextField("Title", text: $note.title)
            .padding([.leading, .trailing])
            .padding([.top, .bottom], 3)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.orange, lineWidth: 1)
            )
        }
        .padding()

        VStack {
            Text("Note")
            .font(.caption)
            .frame(maxWidth: .infinity,
                alignment: .leading)
        TextEditor(text: $note.body)
            .padding([.leading, .trailing])
            .padding([.top, .bottom], 3)
            .cornerRadius(10)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(.orange, lineWidth: 1)
            )
        }
        .padding()
    }
}