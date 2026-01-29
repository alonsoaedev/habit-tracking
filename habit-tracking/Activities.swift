//
//  Activity.swift
//  habit-tracking
//
//  Created by Alonso Acosta Enriquez on 29/01/26.
//

import Foundation

struct Activity: Identifiable, Codable {
    var id = UUID()
    var name: String
    var description: String
    var count: Int = 0
}

@Observable
class Activities {
    var activities: [Activity] = [] {
        didSet {
            if let activitiesEncoded = try? JSONEncoder().encode(activities) {
                UserDefaults.standard.set(activitiesEncoded, forKey: "habit_tracking__activities")
            }
        }
    }
    
    init() {
        if let activitiesData = UserDefaults.standard.data(forKey: "habit_tracking__activities") {
            if let activitiesDecoded = try? JSONDecoder().decode([Activity].self, from: activitiesData) {
                activities = activitiesDecoded
                return
            }
        }
        
        activities = []
    }
}
