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
    
    func deleteActivities(at offsets: IndexSet) {
        activities.activities.remove(atOffsets: offsets)
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if activities.activities.isEmpty {
                    Text("No activities to track")
                } else {
                    List {
                        ForEach($activities.activities) { $activity in
                            NavigationLink {
                                ActivityDetailView(activity: $activity)
                            } label: {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(activity.name)
                                    Text("\(activity.count)")
                                        .foregroundStyle(activity.count > 0 ? .green : .gray)
                                }
                            }
                        }
                        .onDelete(perform: deleteActivities)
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
