//
//  Activity.swift
//  habit-tracking
//
//  Created by Alonso Acosta Enriquez on 29/01/26.
//

import Foundation

struct Activity: Identifiable {
    var id = UUID()
    var name: String
    var description: String
    var count: Int = 0
}

@Observable
class Activities {
    var activities: [Activity] = []
}
