//
//  ActivityDetailView.swift
//  habit-tracking
//
//  Created by Alonso Acosta Enriquez on 29/01/26.
//

import SwiftUI

struct ActivityDetailView: View {
    @Binding var activity: Activity
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                Text("Description")
                    .font(.title)
                Text(activity.description)
                    .padding(.bottom)
                
                Text("Times completed")
                    .font(.title)
                Text("\(activity.count)")
                    .padding(.bottom)
                
                Spacer()
                
                Button {
                    activity.count += 1
                } label: {
                    Text("Complete")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding()
            }
            .navigationTitle(activity.name)
            .padding()
        }
    }
}

#Preview {
    var activity: Activity = Activity(
        name: "Learn iOS",
        description: "Learn how to build iOS apps with SwiftUI"
    )
    
    ActivityDetailView(
        activity: .constant(activity)
    )
}
