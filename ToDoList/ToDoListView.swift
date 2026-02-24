//
//  ToDoListView.swift
//  ToDoList
//  Created by John Gallaugher on 2/23/26.
//  YouTube.com/profgallaugher - gallaugher.bsky.social


import SwiftUI

struct ToDoListView: View {
    @State private var toDos = ["Learn Swift",
                                "Build Apps",
                                "Change the World",
                                "Bring the Awesome",
                                "Take a Vacation"]
    var body: some View {
        NavigationStack {
            List {
                ForEach(toDos, id: \.self) { toDo in
                    NavigationLink {
                        DetailView(passedValue: toDo)
                    } label: {
                        Text(toDo)
                    }

                }
            }
            .navigationTitle("To Do List:")
            .listStyle(.plain)
        }
    }
}

#Preview {
    ToDoListView()
}
