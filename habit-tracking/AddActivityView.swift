//
//  AddHabit.swift
//  habit-tracking
//
//  Created by Alonso Acosta Enriquez on 29/01/26.
//

import SwiftUI

struct AddActivityView: View {
    @Environment(\.dismiss) var dismiss
    @State private var name: String = ""
    @State private var description: String = ""
    
    var activities: Activities
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $name)
                TextField("Description", text: $description)
            }
            .navigationTitle("Add activity")
            .toolbar {
                Button("Save") {
                    activities.activities.append(Activity(name: name, description: description))
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    AddActivityView(activities: Activities())
}
