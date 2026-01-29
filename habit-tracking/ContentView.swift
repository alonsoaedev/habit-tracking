//
//  ContentView.swift
//  habit-tracking
//
//  Created by Alonso Acosta Enriquez on 29/01/26.
//

import SwiftUI

struct ContentView: View {
    @State private var activities = Activities()
    @State private var showAddActivitySheet: Bool = false
    
    var body: some View {
        NavigationStack {
            Group {
                if activities.activities.isEmpty {
                    Text("No hay actividades por rastrear.")
                } else {
                    List {
                        ForEach(activities.activities) { activity in
                            NavigationLink(activity.name) {
                                VStack {
                                    Text(activity.description)
                                }
                                .navigationTitle(activity.name)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Activities")
            .toolbar {
                Button("Plus", systemImage: "plus") {
                    showAddActivitySheet.toggle()
                }
            }
        }
        .sheet(isPresented: $showAddActivitySheet) {
            AddActivityView(activities: activities)
        }
    }
}

#Preview {
    ContentView()
}
