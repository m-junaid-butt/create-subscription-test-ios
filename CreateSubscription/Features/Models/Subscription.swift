//
//  Subscription.swift
//  CreateSubscription
//
//  Created by Junaid Butt on 06/11/2025.
//

import Foundation

struct Subscription: Identifiable, Equatable, Codable {
    let id: UUID
    let serviceTitle: String
    let serviceImageName: String?
    let amountDisplay: String
    let category: String
    let startDate: Date
    let frequency: String
    let isActive: Bool
}
